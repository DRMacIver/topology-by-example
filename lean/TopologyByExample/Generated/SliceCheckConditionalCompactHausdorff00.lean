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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalArithmeticCases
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
# Conditional witness shard 00 for `compact-hausdorff`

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

namespace TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff00
open TopologyByExample.Generated.SliceCheckConditionalCompactHausdorffCore

namespace conditionalProof2
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact2 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact7 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic6 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact9 branchAxiom1) (fact12 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact16 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic7 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan))) (fact19 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact18 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic8 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (SecondCountableTopology TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.FranklinRajagopalan))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 (Finite TopologyByExample.CompactFranklinRajagopalan) (SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-finite» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-separable» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic10 (Countable (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) (TopologicalSpace.SeparableSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic14 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact32 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact0 branchAxiom1) (fact16 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact34 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact36 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact41 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 (HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact14 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic18 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (h4 := h4)) (fact0 branchAxiom1) (fact16 branchAxiom1) (fact42 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic19 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3)) (fact1 branchAxiom1) (fact17 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact45 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic20 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan))) (fact20 branchAxiom1) (fact19 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact47 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-metrizable» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact44 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact57 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic21 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan))) (fact64 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic22 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan))) (fact62 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FirstCountableTopology (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-first-countable» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(FrechetUrysohnSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (SequentialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SequentialSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-sequential» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CountablyTightSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.RadialSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-radial» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space))) (fact1 branchAxiom1) (fact17 branchAxiom1) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact42 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic3 (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact79 branchAxiom1) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic8 (CompactSpace TopologyByExample.FranklinRajagopalan) (Finite TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan :=
  propLogic23 (Finite TopologyByExample.FranklinRajagopalan) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2)) (fact63 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic24 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic25 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic26 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact86 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic27 (TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (T2Space TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact21 branchAxiom1) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact88 branchAxiom1) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic21 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (ParacompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan))) (fact64 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan))) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic10 (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact101 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (DiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact100 branchAxiom1) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic31 (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact11 branchAxiom1) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-scattered» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact105 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic10 (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic10 (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact107 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact100 branchAxiom1) (fact108 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.FranklinCompact.Space))) (fact109 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic21 (Finite TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinRajagopalan))) (fact63 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected TopologyByExample.FranklinRajagopalan) :=
  propLogic32 (ExtremallyDisconnected TopologyByExample.FranklinRajagopalan) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FranklinRajagopalan))) (fact19 branchAxiom1) (fact112 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.FranklinRajagopalan))) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact114 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic33 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.FranklinRajagopalan))) (fact19 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic34 (CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan) (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h3 := h3)) (fact116 branchAxiom1) (fact60 branchAxiom1) (fact114 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-f-space» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact117 branchAxiom1)
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := by
  have h195 : (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
  have h194 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := propLogic10 (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) h195 (fact69 branchAxiom1)
  exact h194
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder) :=
  propLogic35 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact119 branchAxiom1)
@[nolint unusedArguments]
theorem fact121 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
@[nolint unusedArguments]
theorem fact122 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan))) (fact121 branchAxiom1)
@[nolint unusedArguments]
theorem fact123 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic10 (Countable TopologyByExample.FranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact124 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan))) (fact123 branchAxiom1)
@[nolint unusedArguments]
theorem fact125 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic37 (Countable TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact122 branchAxiom1) (fact124 branchAxiom1)
@[nolint unusedArguments]
theorem fact126 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-dyadic» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact125 branchAxiom1)
@[nolint unusedArguments]
theorem fact127 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2)) (fact60 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact128 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact127 branchAxiom1)
@[nolint unusedArguments]
theorem fact129 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact130 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact129 branchAxiom1)
@[nolint unusedArguments]
theorem fact131 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  have h217 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h217
  have _h216 : Nonempty ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) := inferInstance
  have _h218 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space))) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
end conditionalProof2
open conditionalProof2 in
theorem conditionalWitness2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (CompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (T2Space (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(Finite (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (∀ S : Set (Set (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) :=
  ⟨(fact4 branchAxiom1), (fact22 branchAxiom1), (fact27 branchAxiom1), (fact31 branchAxiom1), (fact39 branchAxiom1), (fact50 branchAxiom1), (fact54 branchAxiom1), (fact30 branchAxiom1), (fact61 branchAxiom1), (fact68 branchAxiom1), (fact71 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1), (fact76 branchAxiom1), (fact81 branchAxiom1), (fact85 branchAxiom1), (fact90 branchAxiom1), (fact91 branchAxiom1), (fact94 branchAxiom1), (fact97 branchAxiom1), (fact99 branchAxiom1), (fact106 branchAxiom1), (fact111 branchAxiom1), (fact115 branchAxiom1), (fact118 branchAxiom1), (fact120 branchAxiom1), (fact126 branchAxiom1), (fact128 branchAxiom1), (fact130 branchAxiom1), (fact131 branchAxiom1)⟩

namespace conditionalProof18
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space TopologyByExample.Helly.Space :=
  propLogic3 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h10 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic40 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact11 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic6 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact13 branchAxiom1) (fact14 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact18 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic8 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-second-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic10 (Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic10 (Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic14 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact27 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact6 branchAxiom1) (fact18 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum :=
  propLogic40 _ _ _ _ _ («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact29 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact34 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 (HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact16 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic18 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (∀ S : Set (Set (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (h4 := h4)) (fact6 branchAxiom1) (fact18 branchAxiom1) (fact35 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic19 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3)) (fact7 branchAxiom1) (fact3 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact38 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic40 _ _ _ _ _ («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact37 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic40 _ _ _ _ _ («conditional_rule.wedge-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact28 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic40 _ _ _ _ _ («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact33 branchAxiom1) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact34 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic40 _ _ _ _ _ («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact54 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-radial» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact57 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic17 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space))) (fact52 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact35 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic10 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic44 (Countable TopologyByExample.Helly.Space) (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Helly.Space) (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) (fact46 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic44 (DiscreteTopology TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Helly.Space))) (fact52 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic45 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2)) (fact4 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic46 _ _ _ _ _ («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic25 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic47 _ _ _ _ _ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact68 branchAxiom1) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic37 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) (fact3 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic49 (CompactSpace TopologyByExample.Helly.Space) (Countable TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space))) (fact7 branchAxiom1) (fact3 branchAxiom1) (fact48 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space))) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic30 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) (fact80 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic30 (PreconnectedSpace TopologyByExample.Helly.Space) (DiscreteTopology TopologyByExample.Helly.Space) (TotallyDisconnectedSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space))) (fact85 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic8 (TotallyDisconnectedSpace TopologyByExample.Helly.Space) (TotallySeparatedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic42 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic31 (ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) (fact19 branchAxiom1) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic10 (Finite TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic50 (CompactSpace TopologyByExample.Helly.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (TopologyByExample.FSpace TopologyByExample.Helly.Space) (Finite TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4)) (fact7 branchAxiom1) (fact3 branchAxiom1) (fact90 branchAxiom1) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic51 _ _ _ _ _ («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) _ o.toPreorder) := by
  have h164 : (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) _ o.toPreorder) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))
  have h163 : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) _ o.toPreorder) h164 (fact74 branchAxiom1)
  exact h163
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic31 (TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) (fact49 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2)) (fact46 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space))) (fact45 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  propLogic48 _ _ _ _ _ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) :=
  propLogic40 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact99 branchAxiom1) (fact85 branchAxiom1)
end conditionalProof18
open conditionalProof18 in
theorem conditionalWitness18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) (TopologyByExample.Helly.Space))) :=
  ⟨(fact8 branchAxiom1), (fact19 branchAxiom1), (fact23 branchAxiom1), (fact26 branchAxiom1), (fact32 branchAxiom1), (fact40 branchAxiom1), (fact44 branchAxiom1), (fact25 branchAxiom1), (fact47 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact53 branchAxiom1), (fact56 branchAxiom1), (fact59 branchAxiom1), (fact62 branchAxiom1), (fact67 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact73 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact82 branchAxiom1), (fact89 branchAxiom1), (fact92 branchAxiom1), (fact93 branchAxiom1), (fact94 branchAxiom1), (fact96 branchAxiom1), (fact98 branchAxiom1), (fact100 branchAxiom1)⟩

namespace conditionalProof48
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic1 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space Bool :=
  propLogic4 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space Bool :=
  propLogic3 (T1Space Bool) (T2Space Bool) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-t1» (X := (Bool))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  have _h14 : Nonempty (ℕ → Bool) := inferInstance
  propLogic3 (TopologyByExample.HasClosedPoint (ℕ → Bool)) (T1Space (ℕ → Bool)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ → Bool))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) := TopologyByExample.KunenChCorsonDiagQuotProdSeq.compactSpace
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  have _h17 : Nonempty (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) := TopologyByExample.KunenChCorsonDiagQuotProdSeq.nonempty
  propLogic4 (CompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Finite Bool :=
  have h22 : Finite Bool := inferInstance
  let : Finite Bool := h22
  (by
    let X := Bool
    let h_finite := h22
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace Bool :=
  propLogic3 (CompactSpace Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-compact» (X := (Bool))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact8 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) := TopologyByExample.KunenChCorsonDiagQuotProdSeq.t2Space
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic4 (T2Space (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (T2Space (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-t2» (X := (Bool))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic54 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact14 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) := TopologyByExample.KunenChCorsonDiagQuotProdSeq.not_firstCountableTopology
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SecondCountableTopology (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic55 _ _ («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic56 _ _ _ _ _ («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic10 (Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) := TopologyByExample.KunenChCorsonDiagQuotProdSeq.not_separableSpace
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic56 _ _ _ _ _ («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic10 (Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) := TopologyByExample.KunenChCorsonDiagQuotProdSeq.corsonCompactSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) := TopologyByExample.KunenChCorsonDiagQuotProdSeq.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) ≤ Cardinal.continuum :=
  propLogic5 (Cardinal.mk (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact26 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic52 _ _ («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1)) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) ≤ Cardinal.continuum :=
  propLogic53 _ _ _ _ _ («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact29 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology Bool :=
  propLogic4 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic4 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic54 _ _ _ _ _ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact33 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic55 _ _ («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic56 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.KunenChCorsonDiagQuotProdSeq.ccc
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic52 _ _ («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-separable» (X := (Bool))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic53 _ _ _ _ _ («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact42 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic58 _ _ _ _ _ («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology Bool :=
  propLogic3 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-first-countable» (X := (Bool))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic4 (FirstCountableTopology (ℕ → Bool)) (FrechetUrysohnSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact50 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : FrechetUrysohnSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (SequentialSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (ℕ → Bool) :=
  propLogic4 (FrechetUrysohnSpace (ℕ → Bool)) (SequentialSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic54 _ _ _ _ _ («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact57 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (SequentialSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic59 _ _ _ _ («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact7 branchAxiom1) (fact13 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-second-countable» (X := (Bool))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact61 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.RadialSpace (ℕ → Bool) := by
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
    have h121 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic4 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h122 (fact67 branchAxiom1)
    exact h121
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic54 _ _ _ _ _ («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact66 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CountablyCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SeqCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) :=
  propLogic17 (CountablyCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (SequentialSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact56 branchAxiom1) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Countable Bool :=
  propLogic3 (Countable Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SeqCompactSpace Bool :=
  propLogic60 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool))) (fact10 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SeqCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-sequentially-compact» (X := (Bool))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic54 _ _ _ _ _ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact72 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Finite (ℕ → Bool)) :=
  propLogic8 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic23 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2)) (fact75 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic61 _ _ _ _ _ («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic25 (Cardinal.mk (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h151 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h150 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h151 (fact67 branchAxiom1)
    exact h150
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic25 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic62 _ _ _ _ _ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact82 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) := TopologyByExample.KunenChCorsonDiagQuotProdSeq.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic8 (CompletelyNormalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic56 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic55 _ _ («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic37 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (T2Space (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)))) (fact14 branchAxiom1) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic56 _ _ _ _ _ («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic58 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic56 _ _ _ _ _ («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Subsingleton Bool) :=
  have h177 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h177
  (by
    let X := Bool
    let h_nontrivial := h177
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic63 _ _ («conditional_rule.countable-power-scattered» (X := (Bool))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic35 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  have _h182 : Nonempty (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1) := TopologyByExample.KunenChCorsonDiagQuotProdSeq.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic56 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact100 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic64 _ _ («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic65 (T2Space (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)))) (fact14 branchAxiom1) (fact102 branchAxiom1) (fact100 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic8 (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)))) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic56 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic31 (ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) (fact16 branchAxiom1) (fact105 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyRegularSpace Bool :=
  propLogic3 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool))) (fact107 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-completely-regular» (X := (Bool))) (fact108 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic66 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool))) (fact109 branchAxiom1) (fact15 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic67 _ _ _ _ _ («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) _ o.toPreorder) := by
  have h206 : (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) _ o.toPreorder) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))
  have h205 : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) _ o.toPreorder) h206 (fact93 branchAxiom1)
  exact h205
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic32 (TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) (fact37 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) :=
  propLogic38 (∀ S : Set (Set (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (h2 := h2)) (fact41 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (fact114 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic58 _ _ _ _ _ («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact115 branchAxiom1)
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic14 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool))) (fact10 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic3 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool))) (fact117 branchAxiom1)
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool))) (fact118 branchAxiom1)
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact49 branchAxiom1) (fact119 branchAxiom1)
@[nolint unusedArguments]
theorem fact121 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PreconnectedSpace Bool) :=
  propLogic68 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool))) (fact1 branchAxiom1) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact122 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic57 _ _ («conditional_rule.countable-power-connected» (X := (Bool))) (fact121 branchAxiom1)
@[nolint unusedArguments]
theorem fact123 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) :=
  propLogic69 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1))) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact6 branchAxiom1) (fact122 branchAxiom1)
end conditionalProof48
open conditionalProof48 in
theorem conditionalWitness48 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool))) ∧ (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space branchAxiom1)) (ℕ → Bool)))) :=
  ⟨(fact12 branchAxiom1), (fact16 branchAxiom1), (fact21 branchAxiom1), (fact25 branchAxiom1), (fact32 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1), (fact24 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact54 branchAxiom1), (fact59 branchAxiom1), (fact65 branchAxiom1), (fact69 branchAxiom1), (fact76 branchAxiom1), (fact80 branchAxiom1), (fact85 branchAxiom1), (fact89 branchAxiom1), (fact92 branchAxiom1), (fact93 branchAxiom1), (fact96 branchAxiom1), (fact99 branchAxiom1), (fact101 branchAxiom1), (fact106 branchAxiom1), (fact111 branchAxiom1), (fact112 branchAxiom1), (fact113 branchAxiom1), (fact116 branchAxiom1), (fact120 branchAxiom1), (fact123 branchAxiom1)⟩

namespace conditionalProof71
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
  propLogic3 (CompactSpace Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-compact» (X := (Bool))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic5 (CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (CompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact4 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space Bool :=
  propLogic4 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-t2» (X := (Bool))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact9 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic5 (T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact14 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SecondCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ («conditional_rule.sum-second-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h38 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic9 _ _ («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic10 (Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (SecondCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic70 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3)) (fact7 branchAxiom1) (fact15 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic71 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space))) (fact15 branchAxiom1) (fact25 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic10 (Countable TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h53 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h53
  have _h52 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h54 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic11 _ _ _ («conditional_rule.product-countable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have h58 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h58
  have _h57 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h59 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic11 _ _ _ («conditional_rule.product-cardinality-at-most-c» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h63 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h63
  have _h62 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h64 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic11 _ _ _ («conditional_rule.product-weight-at-most-c» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic72 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space))) (fact7 branchAxiom1) (fact15 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h72 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h72
  have _h71 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h73 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic11 _ _ _ («conditional_rule.product-metrizable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h77 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h77
  have _h76 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  propLogic9 _ _ («conditional_rule.product-separable-second-factor» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space))) (fact7 branchAxiom1) (fact15 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic73 (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4)) (fact7 branchAxiom1) (fact15 branchAxiom1) (fact38 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h85 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h85
  have _h84 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  propLogic9 _ _ («conditional_rule.product-countable-chain-condition-second-factor» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h90 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic9 _ _ («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic74 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact44 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h101 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h101
  have _h100 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h102 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic75 _ _ _ («conditional_rule.product-radial-factors» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic10 (FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h109 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h109
  have _h108 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h110 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic75 _ _ _ («conditional_rule.product-sequential-factors» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology Bool :=
  propLogic4 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-second-countable» (X := (Bool))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact44 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic76 _ _ _ _ _ _ _ («conditional_rule.product-countable-tightness-compact-t2» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact7 branchAxiom1) (fact15 branchAxiom1) (fact55 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable Bool :=
  propLogic3 (Countable Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace Bool :=
  propLogic60 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool))) (fact2 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-sequentially-compact» (X := (Bool))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact59 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic5 (SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact63 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic10 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic10 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic23 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2)) (fact38 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) :=
  have h146 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h146
  have _h145 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h147 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic24 _ _ _ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic27 (TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) (fact16 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact70 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h158 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic9 _ _ («conditional_rule.product-perfectly-normal-first-factor» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic77 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1) (fact9 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h166 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h166
  have _h165 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h167 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic75 _ _ _ («conditional_rule.product-hereditarily-paracompact-factors» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 (T1Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic78 _ _ _ _ _ _ _ _ _ («conditional_rule.product-completely-normal-compact-t1-infinite» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact7 branchAxiom1) (fact77 branchAxiom1) (fact66 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h177 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h177
  have _h176 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h178 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic79 _ _ _ («conditional_rule.product-hereditarily-separable-factors» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton Bool) :=
  have h184 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h184
  (by
    let X := Bool
    let h_nontrivial := h184
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic63 _ _ («conditional_rule.countable-power-scattered» (X := (Bool))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic11 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h188 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h188
  have _h187 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h189 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic13 _ _ _ («conditional_rule.product-scattered» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic80 (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact85 branchAxiom1) (fact9 branchAxiom1) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-zero-dimensional» (X := (Bool))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) :=
  propLogic2 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact87 branchAxiom1) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space))) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic80 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space))) (fact92 branchAxiom1) (fact15 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic5 (ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) (ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact90 branchAxiom1) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (ℕ → Bool)) :=
  propLogic8 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic21 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool))) (fact62 branchAxiom1) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic32 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool))) (fact13 branchAxiom1) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic11 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h216 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic9 _ _ («conditional_rule.product-extremally-disconnected-first-factor» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic66 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space))) (fact101 branchAxiom1) (fact15 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h224 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h224
  have _h223 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h225 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic79 _ _ _ («conditional_rule.product-f-space-factors» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h229 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h228 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic74 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h229 (fact57 branchAxiom1) (fact33 branchAxiom1)
  exact h228
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have h231 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h231
  have _h230 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h232 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic81 _ _ _ _ _ («conditional_rule.product-linearly-orderable-compact-factors» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact7 branchAxiom1) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h238 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h238
  have _h237 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h239 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic11 _ _ _ («conditional_rule.product-dyadic» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact108 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact109 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h249 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h249
  have _h248 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h250 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic13 _ _ _ («conditional_rule.product-eberlein-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) :=
  propLogic13 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact108 branchAxiom1)
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h256 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h256
  have _h255 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h257 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic13 _ _ _ («conditional_rule.product-corson-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact112 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic10 (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic32 (PreconnectedSpace TopologyByExample.FortTwoToC.Space) (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space))) (fact93 branchAxiom1) (fact114 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) :=
  have h265 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h265
  have _h264 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) := inferInstance
  have _h266 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic11 _ _ _ («conditional_rule.product-connected» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool))) (Y := (TopologyByExample.FortTwoToC.Space))) (fact115 branchAxiom1)
end conditionalProof71
open conditionalProof71 in
theorem conditionalWitness71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) ∧ (T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(SequentialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (ℕ → Bool)) × (TopologyByExample.FortTwoToC.Space)))) :=
  ⟨(fact8 branchAxiom1), (fact16 branchAxiom1), (fact23 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact58 branchAxiom1), (fact47 branchAxiom1), (fact64 branchAxiom1), (fact68 branchAxiom1), (fact69 branchAxiom1), (fact73 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact84 branchAxiom1), (fact94 branchAxiom1), (fact100 branchAxiom1), (fact103 branchAxiom1), (fact105 branchAxiom1), (fact107 branchAxiom1), (fact111 branchAxiom1), (fact113 branchAxiom1), (fact116 branchAxiom1)⟩

theorem conditional74_contextAxiom0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (TopologyByExample.SuslinLine.ExistsBinarySouslinTree) := TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
  have h1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by tauto
  exact h1
assert_standard_axioms conditional74_contextAxiom0
theorem conditional74_contextAxiom1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (Cardinal.continuum.{0} = Cardinal.aleph 1) := TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
  have h1 : Cardinal.continuum.{0} = Cardinal.aleph 1 := by tauto
  have h4 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) := TopologyByExample.TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch
  have h3 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 := by tauto
  exact h3
assert_standard_axioms conditional74_contextAxiom1
namespace conditionalProof74
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space (conditional74_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace (conditional74_contextAxiom1 branchAxiom1); infer_instance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic7 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact3 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) := by exact TopologyByExample.SuslinProductCone.interval_not_separable (conditional74_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic10 (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic10 (Finite (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic10 (Countable ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic14 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact14 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum := TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.OnePointTodorcevicStrongS ≤ Cardinal.continuum :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact17 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic19 (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (h3 := h3)) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_weightAtMostContinuum (conditional74_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic20 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact5 branchAxiom1) (fact4 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact21 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact14 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic3 (LindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic5 (HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (LindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact29 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace (conditional74_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.TodorcevicStrongSSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact31 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic22 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact36 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic4 (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS := TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn (conditional74_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact40 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (SequentialSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (SequentialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact43 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (SequentialSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.todorcevicStrongS_hereditarilySeparable (conditional74_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact46 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable (conditional74_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := by
  first
  | infer_instance
  |
    have h81 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))
    have h80 : TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := propLogic4 (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) _ o.toPreorder) (TopologyByExample.RadialSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) h81 (fact51 branchAxiom1)
    exact h80
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.RadialSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RadialSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact52 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := by
  first
  | infer_instance
  |
    have h87 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))
    have h86 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) h87 (fact51 branchAxiom1) (fact14 branchAxiom1)
    exact h86
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic82 _ _ («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact55 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic23 (Finite (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (h2 := h2)) (fact55 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic83 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic3 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace (conditional74_contextAxiom1 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic3 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic84 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact64 branchAxiom1) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (TopologyByExample.ContainsBetaNat TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic26 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact62 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS :=
  propLogic4 (CompactSpace TopologyByExample.OnePointTodorcevicStrongS) (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic30 (CountablyCompactSpace TopologyByExample.OnePointTodorcevicStrongS) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (PerfectlyNormalSpace TopologyByExample.OnePointTodorcevicStrongS) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OnePointTodorcevicStrongS))) (fact68 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic85 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact32 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic8 (TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) (ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OnePointTodorcevicStrongS) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) :=
  propLogic0 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact61 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic10 (Countable (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic49 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Countable (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact16 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic10 (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact81 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) :=
  propLogic5 (RegularSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact3 branchAxiom1) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic32 (PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (RegularSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact86 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic38 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (ExtremallyDisconnected (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact81 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic50 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Finite (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (h4 := h4)) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact10 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := by
  have h155 : (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) := by
    clear * -
    let X : Type _ := TopologyByExample.OnePointTodorcevicStrongS
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS)
  have h154 : ¬(∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) := propLogic74 (∀ S : Set (Set TopologyByExample.OnePointTodorcevicStrongS), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.OnePointTodorcevicStrongS) (∃ o : LinearOrder TopologyByExample.OnePointTodorcevicStrongS, @OrderTopology TopologyByExample.OnePointTodorcevicStrongS _ o.toPreorder) h155 (fact34 branchAxiom1) (fact38 branchAxiom1)
  exact h154
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic38 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact61 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) := by
  have h164 : (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) → (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := h1
    let : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))
  have h163 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) := propLogic86 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) _ o.toPreorder) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) h164 (fact81 branchAxiom1) (fact51 branchAxiom1) (fact8 branchAxiom1)
  exact h163
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  propLogic12 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) :=
  have _h170 : Nonempty (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) := inferInstance
  have _h171 : Nonempty TopologyByExample.OnePointTodorcevicStrongS := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1))) (Y := (TopologyByExample.OnePointTodorcevicStrongS)))
end conditionalProof74
open conditionalProof74 in
theorem conditionalWitness74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (T2Space ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(Finite ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(Countable ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (Cardinal.mk ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (∀ S : Set (Set ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (SequentialSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (SeqCompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (CompletelyNormalSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)), @OrderTopology ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval (conditional74_contextAxiom0 branchAxiom1)) ⊕ (TopologyByExample.OnePointTodorcevicStrongS)))) :=
  ⟨(fact2 branchAxiom1), (fact7 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact20 branchAxiom1), (fact24 branchAxiom1), (fact27 branchAxiom1), (fact12 branchAxiom1), (fact35 branchAxiom1), (fact39 branchAxiom1), (fact42 branchAxiom1), (fact45 branchAxiom1), (fact50 branchAxiom1), (fact54 branchAxiom1), (fact58 branchAxiom1), (fact60 branchAxiom1), (fact67 branchAxiom1), (fact70 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact80 branchAxiom1), (fact84 branchAxiom1), (fact89 branchAxiom1), (fact91 branchAxiom1), (fact93 branchAxiom1), (fact95 branchAxiom1), (fact98 branchAxiom1), (fact99 branchAxiom1), (fact100 branchAxiom1)⟩

namespace conditionalProof77
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact3 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.ConnectedFedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic72 (Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic10 (Finite (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_separableSpace
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic10 (Countable ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) (TopologicalSpace.SeparableSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogic13 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraTwoToC.countableChainCondition
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact21 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic87 (Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (SequentialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact3 branchAxiom1) (fact25 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (SequentialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic88 (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4)) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact22 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic89 (Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.RadialSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact3 branchAxiom1) (fact20 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic90 (Finite (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (h2 := h2)) (fact9 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.extremallyDisconnected
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic14 (ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact37 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic91 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic28 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact34 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic92 (CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space) (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (T2Space TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ _ h3 h4 ↦ «conditional_rule.compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3) (h4 := h4)) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact22 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ContainsBetaNat ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) :=
  propLogic24 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact43 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic93 (∀ S : Set (Set (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T1Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (h2 := h2)) (fact21 branchAxiom1) (fact47 branchAxiom1) (fact48 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic91 (CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic37 (Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact25 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := TopologyByExample.ConnectedFedorchuk.not_zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := TopologyByExample.ConnectedFedorchuk.preconnectedSpace
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic10 (DiscreteTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact59 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 (TotallyDisconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic31 (ExtremallyDisconnected (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact3 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic50 (CompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.FSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Finite (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (h4 := h4)) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact9 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) _ o.toPreorder) := by
  have h111 : (∃ o : LinearOrder (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedFedorchuk.Space branchAxiom1
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))
  have h108 : ¬(∃ o : LinearOrder (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) _ o.toPreorder) := propLogic74 (TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1), @OrderTopology (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) _ o.toPreorder) h111 (fact68 branchAxiom1) (fact7 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder) :=
  propLogic56 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic38 (CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.DyadicSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact46 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic37 (Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact25 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) :=
  have _h126 : Nonempty (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) := inferInstance
  have _h127 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ConnectedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
end conditionalProof77
open conditionalProof77 in
theorem conditionalWitness77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (T2Space ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(Finite ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConnectedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact13 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact12 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact36 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact45 branchAxiom1), (fact50 branchAxiom1), (fact52 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact64 branchAxiom1), (fact67 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact75 branchAxiom1), (fact76 branchAxiom1), (fact77 branchAxiom1)⟩

namespace conditionalProof80
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact3 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (T1Space TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h12 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h11 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic38 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) h12 (fact9 branchAxiom1) (fact10 branchAxiom1)
  exact h11
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic32 (Finite TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (T1Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact8 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact16 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact15 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic94 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact1 branchAxiom1) (fact5 branchAxiom1) (fact4 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic38 (CompletelyRegularSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) (Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) (ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) (fact19 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum) :=
  propLogic13 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact25 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic72 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact33 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact36 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic87 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact3 branchAxiom1) (fact25 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.SineInsertionConstruction.Space) (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact44 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic89 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact3 branchAxiom1) (fact33 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 (Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic90 (Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2)) (fact51 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic14 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact1 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogic95 (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (Finite TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2)) (fact55 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic24 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact59 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact64 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic93 (∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2)) (fact36 branchAxiom1) (fact67 branchAxiom1) (fact68 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact58 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact32 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic10 (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic30 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact9 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic31 (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) (T1Space TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact8 branchAxiom1) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic10 (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic38 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact9 branchAxiom1) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic34 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h3 := h3)) (fact18 branchAxiom1) (fact37 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder) :=
  propLogic35 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic38 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.DyadicSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact58 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic37 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact25 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  have _h152 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h153 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
end conditionalProof80
open conditionalProof80 in
theorem conditionalWitness80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact6 branchAxiom1), (fact13 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact28 branchAxiom1), (fact31 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact42 branchAxiom1), (fact43 branchAxiom1), (fact47 branchAxiom1), (fact49 branchAxiom1), (fact54 branchAxiom1), (fact57 branchAxiom1), (fact63 branchAxiom1), (fact66 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact72 branchAxiom1), (fact76 branchAxiom1), (fact21 branchAxiom1), (fact79 branchAxiom1), (fact81 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact87 branchAxiom1), (fact88 branchAxiom1), (fact89 branchAxiom1)⟩

namespace conditionalProof88
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact3 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.CompactUncountableStar) :=
  propLogic8 (FirstCountableTopology TopologyByExample.CompactUncountableStar) (SecondCountableTopology TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CompactUncountableStar))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.CompactUncountableStar) :=
  propLogic10 (Finite TopologyByExample.CompactUncountableStar) (SecondCountableTopology TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactUncountableStar))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic10 (Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) (TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) ≤ Cardinal.continuum) :=
  propLogic12 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar :=
  propLogic19 (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (h3 := h3)) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) :=
  propLogic0 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact16 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic87 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact3 branchAxiom1) (fact16 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SequentialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic12 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic12 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.hereditarilySeparableSpace
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar :=
  propLogic96 (CompactSpace TopologyByExample.CompactUncountableStar) (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar))) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactUncountableStar))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactUncountableStar))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) :=
  propLogic0 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact30 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic89 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.RadialSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact3 branchAxiom1) (fact36 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic12 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic72 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic10 (Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SecondCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) := TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic90 (Finite (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2)) (fact41 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic12 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.CompactUncountableStar :=
  propLogic3 (T1Space TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactUncountableStar))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogic10 (DiscreteTopology TopologyByExample.CompactUncountableStar) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) :=
  propLogic44 (DiscreteTopology TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactUncountableStar))) (fact33 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar :=
  propLogic45 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) (T1Space TopologyByExample.CompactUncountableStar) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactUncountableStar)) (h2 := h2)) (fact45 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) :=
  propLogic97 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) := TopologyByExample.Fedorchuk.completelyNormalSpace
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactUncountableStar))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic26 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact51 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic3 (T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T2Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (FirstCountableTopology (TopologyByExample.Fedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact59 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic93 (∀ S : Set (Set (TopologyByExample.Fedorchuk.Space branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (NormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (T1Space (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (h2 := h2)) (fact56 branchAxiom1) (fact57 branchAxiom1) (fact58 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic12 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) :=
  propLogic0 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact50 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactUncountableStar))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) :=
  propLogic44 (DiscreteTopology TopologyByExample.CompactUncountableStar) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CompactUncountableStar))) (fact66 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar) (LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic3 (LocallyConnectedSpace TopologyByExample.CompactUncountableStar) (LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompactUncountableStar))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) :=
  propLogic30 (LocallyConnectedSpace TopologyByExample.CompactUncountableStar) (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) (ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar))) (fact70 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.arcConnectedSpace
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CompactUncountableStar))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic3 (PreconnectedSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactUncountableStar))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreirreducibleSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.CompactUncountableStar) :=
  propLogic38 (PreconnectedSpace TopologyByExample.CompactUncountableStar) (ExtremallyDisconnected TopologyByExample.CompactUncountableStar) (PreirreducibleSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactUncountableStar))) (fact75 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) :=
  propLogic50 (CompactSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) (TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) (Finite TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (h4 := h4)) (fact1 branchAxiom1) (fact4 branchAxiom1) (fact8 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := by
  have h131 : (CompactSpace TopologyByExample.CompactUncountableStar) → (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) → (FirstCountableTopology TopologyByExample.CompactUncountableStar) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactUncountableStar
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.CompactUncountableStar := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
  have h130 : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := propLogic98 (CompactSpace TopologyByExample.CompactUncountableStar) (FirstCountableTopology TopologyByExample.CompactUncountableStar) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) h131 (fact1 branchAxiom1) (fact31 branchAxiom1) (fact6 branchAxiom1)
  exact h130
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) _ o.toPreorder) :=
  propLogic42 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactUncountableStar))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic29 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic37 (Cardinal.mk (TopologyByExample.Fedorchuk.Space branchAxiom1) ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact16 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (TopologyByExample.EberleinCompactSpace (TopologyByExample.Fedorchuk.Space branchAxiom1)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic12 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  propLogic12 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) :=
  have _h146 : Nonempty (TopologyByExample.Fedorchuk.Space branchAxiom1) := inferInstance
  have _h147 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Fedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.CompactUncountableStar)))
end conditionalProof88
open conditionalProof88 in
theorem conditionalWitness88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (T2Space ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(Finite ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(Countable ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(Cardinal.mk ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(SequentialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (CompletelyNormalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)), @OrderTopology ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Fedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.CompactUncountableStar)))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact9 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact19 branchAxiom1), (fact22 branchAxiom1), (fact12 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact44 branchAxiom1), (fact49 branchAxiom1), (fact54 branchAxiom1), (fact55 branchAxiom1), (fact62 branchAxiom1), (fact63 branchAxiom1), (fact65 branchAxiom1), (fact68 branchAxiom1), (fact72 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact87 branchAxiom1), (fact88 branchAxiom1), (fact89 branchAxiom1)⟩

namespace conditionalProof101
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h5 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h4 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) h5 (fact4 branchAxiom1)
    exact h4
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact3 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h18 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h17 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic99 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h18 (fact1 branchAxiom1) (fact4 branchAxiom1) (fact11 branchAxiom1)
  exact h17
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h19 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h16 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic100 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h19 (fact4 branchAxiom1) (fact12 branchAxiom1)
  exact h16
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic10 (Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) (TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic70 (Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3)) (fact1 branchAxiom1) (fact5 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum) :=
  propLogic29 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h41 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h40 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic100 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h41 (fact4 branchAxiom1) (fact12 branchAxiom1)
  exact h40
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic74 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact31 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic12 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic6 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact1 branchAxiom1) (fact5 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact36 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic23 (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2)) (fact38 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic97 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h70 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h69 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) h70 (fact4 branchAxiom1)
    exact h69
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic26 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact43 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic4 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic30 (CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact47 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact42 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact54 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic80 (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact56 branchAxiom1) (fact3 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic4 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic80 (ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact58 branchAxiom1) (fact5 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) :=
  propLogic0 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact57 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic50 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (Finite TopologyByExample.ClosedOrdinalCPlus.Space) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4)) (fact1 branchAxiom1) (fact5 branchAxiom1) (fact9 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := by
  have h115 : (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
  have h108 : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := propLogic74 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) h115 (fact66 branchAxiom1) (fact67 branchAxiom1)
  exact h108
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder) :=
  propLogic43 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic38 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact44 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h124 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h123 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic31 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) h124 (fact4 branchAxiom1) (fact20 branchAxiom1)
  exact h123
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  propLogic29 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) :=
  have _h130 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h131 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
end conditionalProof101
open conditionalProof101 in
theorem conditionalWitness101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) :=
  ⟨(fact2 branchAxiom1), (fact6 branchAxiom1), (fact10 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact15 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact35 branchAxiom1), (fact39 branchAxiom1), (fact41 branchAxiom1), (fact46 branchAxiom1), (fact49 branchAxiom1), (fact50 branchAxiom1), (fact51 branchAxiom1), (fact53 branchAxiom1), (fact55 branchAxiom1), (fact60 branchAxiom1), (fact63 branchAxiom1), (fact64 branchAxiom1), (fact69 branchAxiom1), (fact71 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1), (fact76 branchAxiom1)⟩

namespace conditionalProof113
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h8 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h7 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h8 (fact4 branchAxiom1)
    exact h7
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic7 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact3 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic8 (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic10 (SecondCountableTopology TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic10 (Finite (OnePoint TopologyByExample.OmegaOne)) (SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (OnePoint TopologyByExample.OmegaOne))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic10 (Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) (TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum :=
  propLogic0 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact18 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic19 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3)) (fact1 branchAxiom1) (fact7 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact21 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic10 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.OmegaOne :=
  propLogic3 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1)) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic21 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne))) (fact32 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne))) (fact30 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic10 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h61 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h60 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic100 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h61 (fact41 branchAxiom1) (fact35 branchAxiom1)
  exact h60
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic74 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact45 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic12 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic82 _ _ («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact50 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h79 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h78 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic17 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) h79 (fact4 branchAxiom1) (fact32 branchAxiom1)
    exact h78
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic8 (CompactSpace TopologyByExample.OmegaOne) (Finite TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic23 (Finite TopologyByExample.OmegaOne) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne) (SeqCompactSpace TopologyByExample.OmegaOne) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2)) (fact54 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne) :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic97 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ContainsBetaNat (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic25 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic26 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact60 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic21 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne))) (fact32 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h102 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h101 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic3 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) h102 (fact4 branchAxiom1)
    exact h101
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic84 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne))) (fact67 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact59 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact73 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic80 (ParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact77 branchAxiom1) (fact3 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic60 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne))) (fact74 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic101 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne))) (fact5 branchAxiom1) (fact79 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic102 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne))) (fact80 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact78 branchAxiom1) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic21 (Finite TopologyByExample.OmegaOne) (SeqCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OmegaOne))) (fact54 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic32 (ExtremallyDisconnected TopologyByExample.OmegaOne) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne))) (fact5 branchAxiom1) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic33 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic66 (CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne))) (fact87 branchAxiom1) (fact7 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := by
  have h149 : (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
  have h142 : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := propLogic74 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) h149 (fact91 branchAxiom1) (fact92 branchAxiom1)
  exact h142
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) :=
  propLogic43 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact0 branchAxiom1) (fact1 branchAxiom1) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic8 (∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OmegaOne))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic10 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic29 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  have _h164 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h165 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne)))
end conditionalProof113
open conditionalProof113 in
theorem conditionalWitness113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(Finite ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne)))) :=
  ⟨(fact2 branchAxiom1), (fact8 branchAxiom1), (fact14 branchAxiom1), (fact17 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact27 branchAxiom1), (fact16 branchAxiom1), (fact29 branchAxiom1), (fact36 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact49 branchAxiom1), (fact53 branchAxiom1), (fact58 branchAxiom1), (fact62 branchAxiom1), (fact63 branchAxiom1), (fact66 branchAxiom1), (fact69 branchAxiom1), (fact72 branchAxiom1), (fact76 branchAxiom1), (fact82 branchAxiom1), (fact86 branchAxiom1), (fact89 branchAxiom1), (fact94 branchAxiom1), (fact96 branchAxiom1), (fact99 branchAxiom1), (fact100 branchAxiom1), (fact101 branchAxiom1)⟩

theorem conditional118_contextAxiom0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by
  classical
  have h2 : (TopologyByExample.OrdinalCombinatorics.Diamond) → (TopologyByExample.SuslinLine.ExistsBinarySouslinTree) := TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
  have h1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree := by tauto
  exact h1
assert_standard_axioms conditional118_contextAxiom0
namespace conditionalProof118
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
  propLogic3 (CompactSpace Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-compact» (X := (Bool))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) :=
  propLogic5 (CompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space Bool :=
  propLogic4 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-t2» (X := (Bool))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) :=
  propLogic5 (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact7 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact12 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) := by exact TopologyByExample.SuslinProductCone.interval_not_separable (conditional118_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic10 (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic10 (Finite (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-finite» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic10 (Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum := TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1)) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ≤ Cardinal.continuum :=
  propLogic5 (Cardinal.mk ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ≤ Cardinal.continuum) (Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool)) (h1 := h1) (h2 := h2)) (fact21 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic14 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact25 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact5 branchAxiom1) (fact13 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact24 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology Bool :=
  propLogic4 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic4 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) :=
  propLogic5 (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact30 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic19 (Cardinal.mk (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) ≤ Cardinal.continuum) (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (h3 := h3)) (fact5 branchAxiom1) (fact13 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact34 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact25 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic10 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-metrizable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-separable» (X := (Bool))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) :=
  propLogic5 (TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact41 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic3 (LindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic5 (HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (LindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact47 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact45 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic10 (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) :=
  have _h88 : Nonempty (ℕ → Bool) := inferInstance
  propLogic9 _ _ («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic74 (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.RadialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact56 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) :=
  have _h98 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h99 : Nonempty (ℕ → Bool) := inferInstance
  propLogic75 _ _ _ («conditional_rule.product-radial-factors» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) :=
  propLogic10 (FrechetUrysohnSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (TopologyByExample.RadialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) :=
  have _h105 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h106 : Nonempty (ℕ → Bool) := inferInstance
  propLogic75 _ _ _ («conditional_rule.product-sequential-factors» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequential» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-second-countable» (X := (Bool))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) :=
  propLogic76 _ _ _ _ _ _ _ («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact3 branchAxiom1) (fact11 branchAxiom1) (fact56 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic4 (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (SequentialSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (SequentialSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact66 branchAxiom1) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ («conditional_rule.sum-radial» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable Bool :=
  propLogic3 (Countable Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace Bool :=
  propLogic60 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool))) (fact2 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-sequentially-compact» (X := (Bool))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) :=
  propLogic5 (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact72 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable (conditional118_contextAxiom0 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := by
  first
  | infer_instance
  |
    have h137 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))
    have h136 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := propLogic17 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) h137 (fact77 branchAxiom1) (fact25 branchAxiom1)
    exact h136
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic2 _ _ _ («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact76 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic23 (Finite (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (h2 := h2)) (fact78 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic24 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) :=
  propLogic27 (TopologyByExample.ContainsBetaNat ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (SeqCompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (T2Space ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)))) (fact12 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic3 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic25 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact82 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact86 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) :=
  have _h157 : Nonempty (ℕ → Bool) := inferInstance
  propLogic9 _ _ («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic77 (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact0 branchAxiom1) (fact7 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) :=
  have _h164 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h165 : Nonempty (ℕ → Bool) := inferInstance
  propLogic75 _ _ _ («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space Bool :=
  propLogic3 (T1Space Bool) (T2Space Bool) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-t1» (X := (Bool))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology Bool :=
  propLogic3 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (ℕ → Bool) :=
  propLogic52 _ _ («conditional_rule.countable-power-first-countable» (X := (Bool))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton Bool) :=
  have h180 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h180
  (by
    let X := Bool
    let h_nontrivial := h180
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic63 _ _ («conditional_rule.countable-power-discrete» (X := (Bool))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) :=
  propLogic103 _ _ _ _ _ _ _ _ _ («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact87 branchAxiom1) (fact94 branchAxiom1) (fact96 branchAxiom1) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic13 _ _ _ («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic10 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact101 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic10 (Countable (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic49 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (Countable (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.ScatteredSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact5 branchAxiom1) (fact13 branchAxiom1) (fact27 branchAxiom1) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-scattered» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := inferInstance
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic10 (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact106 branchAxiom1) (fact107 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact108 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) :=
  propLogic5 (RegularSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact13 branchAxiom1) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic32 (PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (RegularSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact111 branchAxiom1) (fact107 branchAxiom1)
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic38 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (ExtremallyDisconnected (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (PreirreducibleSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact106 branchAxiom1) (fact112 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic50 (CompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.ContainsBetaNat (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.FSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (Finite (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (T2Space (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (h4 := h4)) (fact5 branchAxiom1) (fact13 branchAxiom1) (fact17 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-f-space» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact115 branchAxiom1)
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := by
  have h219 : (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) → (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))
  have h216 : ¬(∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) := propLogic74 (∀ S : Set (Set (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1), @OrderTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) _ o.toPreorder) h219 (fact117 branchAxiom1) (fact53 branchAxiom1)
  exact h216
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) _ o.toPreorder) :=
  have _h220 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  have _h221 : Nonempty (ℕ → Bool) := inferInstance
  propLogic104 _ _ _ _ _ («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) (Y := (ℕ → Bool))) (fact0 branchAxiom1) (fact118 branchAxiom1)
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) _ o.toPreorder) :=
  propLogic56 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact4 branchAxiom1) (fact5 branchAxiom1) (fact119 branchAxiom1)
@[nolint unusedArguments]
theorem fact121 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic38 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.DyadicSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact83 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact122 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.DyadicSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-dyadic» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact121 branchAxiom1)
@[nolint unusedArguments]
theorem fact123 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) := by
  have h231 : (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) → (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) → (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) _ o.toPreorder) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) := by
    clear * -
    let X : Type _ := TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := h1
    let : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))
  have h230 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) := propLogic86 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)), @OrderTopology (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) _ o.toPreorder) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) h231 (fact106 branchAxiom1) (fact77 branchAxiom1) (fact15 branchAxiom1)
  exact h230
@[nolint unusedArguments]
theorem fact124 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact123 branchAxiom1)
@[nolint unusedArguments]
theorem fact125 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact124 branchAxiom1)
@[nolint unusedArguments]
theorem fact126 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  propLogic11 _ _ _ («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) (fact123 branchAxiom1)
@[nolint unusedArguments]
theorem fact127 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) :=
  have h238 : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := inferInstance
  let : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := h238
  have h239 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h239
  have _h237 : Nonempty ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) := inferInstance
  have _h240 : Nonempty (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)) := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool))) (Y := (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))
end conditionalProof118
open conditionalProof118 in
theorem conditionalWitness118 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (CompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) ∧ (T2Space (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) ∧ (¬(Finite (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(Countable (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (Cardinal.mk (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (∀ S : Set (Set (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(SequentialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (SeqCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1)))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(CompletelyNormalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))), @OrderTopology (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) × (ℕ → Bool)) ⊕ (TopologyByExample.SuslinProductCone.Interval (conditional118_contextAxiom0 branchAxiom1))))) :=
  ⟨(fact6 branchAxiom1), (fact14 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact29 branchAxiom1), (fact36 branchAxiom1), (fact39 branchAxiom1), (fact19 branchAxiom1), (fact50 branchAxiom1), (fact55 branchAxiom1), (fact60 branchAxiom1), (fact62 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact79 branchAxiom1), (fact81 branchAxiom1), (fact85 branchAxiom1), (fact89 branchAxiom1), (fact92 branchAxiom1), (fact100 branchAxiom1), (fact102 branchAxiom1), (fact105 branchAxiom1), (fact109 branchAxiom1), (fact114 branchAxiom1), (fact116 branchAxiom1), (fact120 branchAxiom1), (fact122 branchAxiom1), (fact125 branchAxiom1), (fact126 branchAxiom1), (fact127 branchAxiom1)⟩

namespace conditionalProof160
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact0 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact3 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (T1Space TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact7 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h12 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h11 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic38 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) h12 (fact9 branchAxiom1 branchAxiom2) (fact10 branchAxiom1 branchAxiom2)
  exact h11
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic32 (Finite TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (T1Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact8 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact14 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact16 branchAxiom1 branchAxiom2) (fact17 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact15 branchAxiom1 branchAxiom2) (fact18 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic94 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact1 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2) (fact4 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact20 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic38 (CompletelyRegularSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) (Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) (ZeroDimensionalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) (fact19 branchAxiom1 branchAxiom2) (fact21 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum :=
  (TopologyByExample.CantorCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one) branchAxiom2
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space) (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact24 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.SineInsertionConstruction.Space ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk TopologyByExample.SineInsertionConstruction.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact1 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2) (fact25 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact23 branchAxiom1 branchAxiom2) (fact26 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact24 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact28 branchAxiom1 branchAxiom2) (fact29 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact24 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact33 branchAxiom1 branchAxiom2) (fact34 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact33 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact34 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact36 branchAxiom1 branchAxiom2) (fact37 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic105 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact39 branchAxiom1 branchAxiom2) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact40 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  (TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic106 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact42 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact43 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact44 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact46 branchAxiom1 branchAxiom2) (fact42 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact47 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic68 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact39 branchAxiom1 branchAxiom2) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact49 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact43 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact42 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic14 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact1 branchAxiom1 branchAxiom2) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogic95 (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (Finite TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2)) (fact53 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic24 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact54 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  have _h88 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) := TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
  have h87 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1) := by
    classical
    tauto
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) h87
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact57 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact58 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact56 branchAxiom1 branchAxiom2) (fact59 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic68 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact39 branchAxiom1 branchAxiom2) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact61 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact62 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic37 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact3 branchAxiom1 branchAxiom2) (fact61 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact64 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact61 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact49 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact67 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic10 (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact10 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic30 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact9 branchAxiom1 branchAxiom2) (fact69 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic31 (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) (T1Space TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact8 branchAxiom1 branchAxiom2) (fact70 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact71 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic10 (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact10 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic38 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact9 branchAxiom1 branchAxiom2) (fact73 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact74 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic34 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h3 := h3)) (fact18 branchAxiom1 branchAxiom2) (fact37 branchAxiom1 branchAxiom2) (fact74 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic11 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact76 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder) :=
  propLogic35 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact0 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic2 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact39 branchAxiom1 branchAxiom2) (fact53 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (h2 := h2)) (fact36 branchAxiom1 branchAxiom2) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact80 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact33 branchAxiom1 branchAxiom2) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic13 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact82 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PreconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) :=
  have _h143 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  have _h144 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
end conditionalProof160
open conditionalProof160 in
theorem conditionalWitness160 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : (CompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (T2Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(Finite ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (Cardinal.mk ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) :=
  ⟨(fact2 branchAxiom1 branchAxiom2), (fact6 branchAxiom1 branchAxiom2), (fact13 branchAxiom1 branchAxiom2), (fact22 branchAxiom1 branchAxiom2), (fact27 branchAxiom1 branchAxiom2), (fact30 branchAxiom1 branchAxiom2), (fact32 branchAxiom1 branchAxiom2), (fact35 branchAxiom1 branchAxiom2), (fact38 branchAxiom1 branchAxiom2), (fact41 branchAxiom1 branchAxiom2), (fact45 branchAxiom1 branchAxiom2), (fact48 branchAxiom1 branchAxiom2), (fact50 branchAxiom1 branchAxiom2), (fact51 branchAxiom1 branchAxiom2), (fact52 branchAxiom1 branchAxiom2), (fact55 branchAxiom1 branchAxiom2), (fact60 branchAxiom1 branchAxiom2), (fact63 branchAxiom1 branchAxiom2), (fact65 branchAxiom1 branchAxiom2), (fact66 branchAxiom1 branchAxiom2), (fact68 branchAxiom1 branchAxiom2), (fact72 branchAxiom1 branchAxiom2), (fact21 branchAxiom1 branchAxiom2), (fact75 branchAxiom1 branchAxiom2), (fact77 branchAxiom1 branchAxiom2), (fact78 branchAxiom1 branchAxiom2), (fact79 branchAxiom1 branchAxiom2), (fact81 branchAxiom1 branchAxiom2), (fact83 branchAxiom1 branchAxiom2), (fact84 branchAxiom1 branchAxiom2)⟩

namespace conditionalProof163
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic1 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact0 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic7 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan))) (fact4 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact3 branchAxiom1 branchAxiom2) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic107 (Finite TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact8 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact9 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  (TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic105 (CompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) (Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) (SeqCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) (fact2 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum :=
  (TopologyByExample.CantorCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one) branchAxiom2
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan))) (fact15 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum :=
  propLogic2 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact14 branchAxiom1 branchAxiom2) (fact16 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic20 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan))) (fact5 branchAxiom1 branchAxiom2) (fact4 branchAxiom1 branchAxiom2) (fact19 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact18 branchAxiom1 branchAxiom2) (fact20 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan))) (fact25 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact24 branchAxiom1 branchAxiom2) (fact26 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact24 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan))) (fact25 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan))) (fact29 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∀ S : Set (Set ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact28 branchAxiom1 branchAxiom2) (fact30 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic105 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact32 branchAxiom1 branchAxiom2) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact33 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic106 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact35 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact36 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (CountablyCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact38 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact39 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic68 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact32 branchAxiom1 branchAxiom2) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact41 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact35 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic108 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact8 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  have _h68 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) := TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
  have h67 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1) := by
    classical
    tauto
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) h67
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic3 (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan))) (fact46 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic27 (TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (T2Space TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact6 branchAxiom1 branchAxiom2) (fact47 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic28 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact45 branchAxiom1 branchAxiom2) (fact48 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic68 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact32 branchAxiom1 branchAxiom2) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact50 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact51 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic37 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact3 branchAxiom1 branchAxiom2) (fact50 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact53 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact50 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact41 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact56 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic99 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeOmegaOne.Space) (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact58 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan))) (fact61 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic101 (T2Space TopologyByExample.FranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan))) (fact4 branchAxiom1 branchAxiom2) (fact62 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic102 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan))) (fact63 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ZeroDimensionalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic2 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact60 branchAxiom1 branchAxiom2) (fact64 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic25 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact8 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (ExtremallyDisconnected TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact3 branchAxiom1 branchAxiom2) (fact66 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact67 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact60 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic66 (CompletelyRegularSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact69 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact8 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact70 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) := by
  have h116 : (∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeOmegaOne.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space)
  have h115 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeOmegaOne.Space, @OrderTopology TopologyByExample.CantorCubeOmegaOne.Space _ o.toPreorder) h116 (fact50 branchAxiom1 branchAxiom2)
  exact h115
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder) :=
  propLogic56 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact0 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact72 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic16 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan))) (fact74 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic10 (Countable TopologyByExample.FranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan))) (fact76 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic36 _ _ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan))) (fact77 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic37 (Countable TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan))) (fact75 branchAxiom1 branchAxiom2) (fact78 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic11 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact79 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.CantorCubeOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (h2 := h2)) (fact28 branchAxiom1 branchAxiom2) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact81 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact24 branchAxiom1 branchAxiom2) (fact22 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic13 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) (fact83 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PreconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) :=
  have _h137 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  have _h138 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic39 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
end conditionalProof163
open conditionalProof163 in
theorem conditionalWitness163 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : (CompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (T2Space ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(Finite ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeOmegaOne.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) :=
  ⟨(fact2 branchAxiom1 branchAxiom2), (fact7 branchAxiom1 branchAxiom2), (fact10 branchAxiom1 branchAxiom2), (fact13 branchAxiom1 branchAxiom2), (fact17 branchAxiom1 branchAxiom2), (fact21 branchAxiom1 branchAxiom2), (fact23 branchAxiom1 branchAxiom2), (fact27 branchAxiom1 branchAxiom2), (fact31 branchAxiom1 branchAxiom2), (fact34 branchAxiom1 branchAxiom2), (fact37 branchAxiom1 branchAxiom2), (fact40 branchAxiom1 branchAxiom2), (fact42 branchAxiom1 branchAxiom2), (fact43 branchAxiom1 branchAxiom2), (fact12 branchAxiom1 branchAxiom2), (fact44 branchAxiom1 branchAxiom2), (fact49 branchAxiom1 branchAxiom2), (fact52 branchAxiom1 branchAxiom2), (fact54 branchAxiom1 branchAxiom2), (fact55 branchAxiom1 branchAxiom2), (fact57 branchAxiom1 branchAxiom2), (fact59 branchAxiom1 branchAxiom2), (fact65 branchAxiom1 branchAxiom2), (fact68 branchAxiom1 branchAxiom2), (fact71 branchAxiom1 branchAxiom2), (fact73 branchAxiom1 branchAxiom2), (fact80 branchAxiom1 branchAxiom2), (fact82 branchAxiom1 branchAxiom2), (fact84 branchAxiom1 branchAxiom2), (fact85 branchAxiom1 branchAxiom2)⟩

namespace conditionalProof169
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic3 (T1Space TopologyByExample.ClosedLongRayCPlus.Space) (T2Space TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasClosedPoint TopologyByExample.ClosedLongRayCPlus.Space :=
  have _h7 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nonempty
  propLogic3 (TopologyByExample.HasClosedPoint TopologyByExample.ClosedLongRayCPlus.Space) (T1Space TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact2 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h10 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) :=
  propLogic109 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact5 branchAxiom1 branchAxiom2) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact8 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) :=
  propLogic110 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact9 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic10 (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic10 (Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) (fact13 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h26 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h25 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogic34 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) h26 (fact15 branchAxiom1 branchAxiom2) (fact16 branchAxiom1 branchAxiom2) (fact12 branchAxiom1 branchAxiom2)
  exact h25
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact17 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic10 (Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) (fact18 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) :=
  propLogic70 (Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (T2Space TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h3 := h3)) (fact6 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) ≤ Cardinal.continuum) :=
  propLogic112 _ _ _ _ _ («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact20 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact11 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic72 (Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (T2Space TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact6 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact20 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 (FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact23 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact24 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h44 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h43 : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) h44 (fact16 branchAxiom1 branchAxiom2)
    exact h43
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic113 (Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) (T2Space TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h4 := h4)) (fact6 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact26 branchAxiom1 branchAxiom2) (fact20 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic112 _ _ _ _ _ («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact27 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic112 _ _ _ _ _ («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact23 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_countablyTightSpace
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) (SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact30 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic10 (FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space) (SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic112 _ _ _ _ _ («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact31 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic112 _ _ _ _ _ («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact30 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic68 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact36 branchAxiom1 branchAxiom2) (fact37 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic55 _ _ («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact38 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic114 _ _ _ _ _ («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact39 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  (TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact41 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic114 _ _ _ _ _ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact42 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) :=
  propLogic115 _ _ _ _ _ («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact44 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
  have _h76 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) := TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
  have h75 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1) := by
    classical
    tauto
  (TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch) h75
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact46 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h80 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h79 : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) h80 (fact16 branchAxiom1 branchAxiom2)
    exact h79
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic25 (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact48 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic116 _ _ _ _ _ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact47 branchAxiom1 branchAxiom2) (fact49 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic4 (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact6 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic30 (CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact51 branchAxiom1 branchAxiom2) (fact23 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact52 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic77 (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (T2Space TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact6 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact54 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic68 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact36 branchAxiom1 branchAxiom2) (fact37 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic55 _ _ («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact56 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic117 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact57 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact30 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact59 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(Finite TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic107 (Finite TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact44 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(DiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic38 (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (DiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) (Finite TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact6 branchAxiom1 branchAxiom2) (fact61 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic30 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (DiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) (TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact15 branchAxiom1 branchAxiom2) (fact62 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic31 (TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space) (T1Space TopologyByExample.ClosedLongRayCPlus.Space) (TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact2 branchAxiom1 branchAxiom2) (fact63 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact64 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(IndiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic10 (IndiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact12 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic30 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (IndiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) (ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact15 branchAxiom1 branchAxiom2) (fact66 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact67 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallySeparatedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 (TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (TotallySeparatedSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact63 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic111 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact69 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic31 (ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) (fact10 branchAxiom1 branchAxiom2) (fact70 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.RealcompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic14 (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (T2Space TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact6 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : CompletelyRegularSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.RealcompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact72 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic66 (CompletelyRegularSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space) (T2Space TopologyByExample.ClosedLongRayCPlus.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact73 branchAxiom1 branchAxiom2) (fact1 branchAxiom1 branchAxiom2) (fact44 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic118 _ _ _ _ _ («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact74 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) _ o.toPreorder) := by
  have h134 : (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) _ o.toPreorder) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))
  have h133 : ¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) _ o.toPreorder) h134 (fact58 branchAxiom1 branchAxiom2)
  exact h133
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic8 (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) (fact28 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic10 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact32 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact78 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic112 _ _ _ _ _ («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact79 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  propLogic112 _ _ _ _ _ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact78 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic3 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact82 branchAxiom1 branchAxiom2)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) :=
  propLogic109 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.ClosedLongRayCPlus.Space))) (fact0 branchAxiom1 branchAxiom2) (fact3 branchAxiom1 branchAxiom2) (fact83 branchAxiom1 branchAxiom2) (fact15 branchAxiom1 branchAxiom2)
end conditionalProof169
open conditionalProof169 in
theorem conditionalWitness169 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) (branchAxiom2 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) ∧ (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) (TopologyByExample.ClosedLongRayCPlus.Space))) :=
  ⟨(fact7 branchAxiom1 branchAxiom2), (fact10 branchAxiom1 branchAxiom2), (fact14 branchAxiom1 branchAxiom2), (fact19 branchAxiom1 branchAxiom2), (fact21 branchAxiom1 branchAxiom2), (fact22 branchAxiom1 branchAxiom2), (fact25 branchAxiom1 branchAxiom2), (fact18 branchAxiom1 branchAxiom2), (fact28 branchAxiom1 branchAxiom2), (fact29 branchAxiom1 branchAxiom2), (fact33 branchAxiom1 branchAxiom2), (fact34 branchAxiom1 branchAxiom2), (fact35 branchAxiom1 branchAxiom2), (fact40 branchAxiom1 branchAxiom2), (fact43 branchAxiom1 branchAxiom2), (fact45 branchAxiom1 branchAxiom2), (fact50 branchAxiom1 branchAxiom2), (fact53 branchAxiom1 branchAxiom2), (fact55 branchAxiom1 branchAxiom2), (fact58 branchAxiom1 branchAxiom2), (fact60 branchAxiom1 branchAxiom2), (fact65 branchAxiom1 branchAxiom2), (fact68 branchAxiom1 branchAxiom2), (fact71 branchAxiom1 branchAxiom2), (fact75 branchAxiom1 branchAxiom2), (fact76 branchAxiom1 branchAxiom2), (fact77 branchAxiom1 branchAxiom2), (fact80 branchAxiom1 branchAxiom2), (fact81 branchAxiom1 branchAxiom2), (fact84 branchAxiom1 branchAxiom2)⟩

namespace conditionalProof180
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.compactSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  have _h3 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic4 (CompactSpace TopologyByExample.CantorCubeOmegaOne.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompactSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) :=
  propLogic119 (CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (CompactSpace TopologyByExample.Helly.Space) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact1 branchAxiom1 branchAxiom2 branchAxiom3) (fact2 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T2Space TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic4 (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T2Space TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T2Space ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) :=
  propLogic119 (T2Space ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (T2Space TopologyByExample.Helly.Space) (T2Space (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact5 branchAxiom1 branchAxiom2 branchAxiom3) (fact6 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.dyadicSpace
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) := TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic105 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact8 branchAxiom1 branchAxiom2 branchAxiom3) (fact9 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SecondCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (FirstCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (SecondCountableTopology TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact10 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic55 _ _ («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact11 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h18 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic9 _ _ («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact12 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Finite ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  propLogic10 (Finite ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) (fact13 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic10 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space))) (fact15 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Countable ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h24 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h25 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic29 _ _ _ («conditional_rule.product-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact16 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum) :=
  (TopologyByExample.CantorCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne) branchAxiom3
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) ≤ Cardinal.continuum) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact18 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Cardinal.mk ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) :=
  have _h31 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h32 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic12 _ _ _ («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact19 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact21 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) (fact23 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic19 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3)) (fact2 branchAxiom1 branchAxiom2 branchAxiom3) (fact6 branchAxiom1 branchAxiom2 branchAxiom3) (fact24 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) :=
  propLogic119 (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact22 branchAxiom1 branchAxiom2 branchAxiom3) (fact25 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) (fact27 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) (fact28 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h47 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h48 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic29 _ _ _ («conditional_rule.product-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact31 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) :=
  propLogic119 (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact32 branchAxiom1 branchAxiom2 branchAxiom3) (fact33 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ∀ S : Set (Set ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) (fact34 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact10 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h59 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic9 _ _ («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact36 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic68 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact8 branchAxiom1 branchAxiom2 branchAxiom3) (fact9 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic55 _ _ («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact38 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.RadialSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h67 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h68 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic120 _ _ _ («conditional_rule.product-radial-factors» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact39 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(FrechetUrysohnSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  propLogic10 (FrechetUrysohnSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (TopologyByExample.RadialSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) (fact40 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic87 (Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.CantorCubeOmegaOne.Space) (T2Space TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact4 branchAxiom1 branchAxiom2 branchAxiom3) (fact21 branchAxiom1 branchAxiom2 branchAxiom3) (fact18 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact42 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SequentialSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h76 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h77 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic120 _ _ _ («conditional_rule.product-sequential-factors» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact43 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic121 _ _ _ _ («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact0 branchAxiom1 branchAxiom2 branchAxiom3) (fact4 branchAxiom1 branchAxiom2 branchAxiom3) (fact38 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h82 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h83 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic120 _ _ _ («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact45 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
  (TopologyByExample.CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one) branchAxiom1
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic52 _ _ («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact47 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space))) (fact49 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space))) (fact50 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic17 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space))) (fact51 branchAxiom1 branchAxiom2 branchAxiom3) (fact52 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) :=
  propLogic119 (SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (SeqCompactSpace TopologyByExample.Helly.Space) (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact48 branchAxiom1 branchAxiom2 branchAxiom3) (fact53 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : T1Space TopologyByExample.Helly.Space :=
  propLogic3 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space))) (fact6 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space))) (fact33 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic44 (Countable TopologyByExample.Helly.Space) (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Helly.Space) (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) (fact56 branchAxiom1 branchAxiom2 branchAxiom3) (fact16 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic44 (DiscreteTopology TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Helly.Space))) (fact51 branchAxiom1 branchAxiom2 branchAxiom3) (fact57 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic45 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2)) (fact55 branchAxiom1 branchAxiom2 branchAxiom3) (fact58 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) :=
  have _h109 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h110 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic97 _ _ _ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact59 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  propLogic27 (TopologyByExample.ContainsBetaNat ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (T2Space ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) (fact7 branchAxiom1 branchAxiom2 branchAxiom3) (fact54 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic68 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact8 branchAxiom1 branchAxiom2 branchAxiom3) (fact9 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
  propLogic8 (CompletelyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeOmegaOne.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact62 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic57 _ _ («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact63 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h121 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic9 _ _ («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact64 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic37 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) (fact6 branchAxiom1 branchAxiom2 branchAxiom3) (fact27 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h126 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h127 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic122 _ _ _ («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact66 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic55 _ _ («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CantorCubeOmegaOne.Space))) (fact62 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h132 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic9 _ _ («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact68 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h135 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h136 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic122 _ _ _ («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact15 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic49 (CompactSpace TopologyByExample.Helly.Space) (Countable TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1 branchAxiom2 branchAxiom3) (fact6 branchAxiom1 branchAxiom2 branchAxiom3) (fact49 branchAxiom1 branchAxiom2 branchAxiom3) (fact16 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h141 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h142 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic29 _ _ _ («conditional_rule.product-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact71 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space))) (fact73 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space))) (fact74 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic30 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) (fact75 branchAxiom1 branchAxiom2 branchAxiom3) (fact28 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h151 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h152 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic29 _ _ _ («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact76 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  have _h157 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.nonempty
  propLogic39 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) :=
  propLogic10 (ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact78 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(ExtremallyDisconnected ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h160 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic9 _ _ («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact79 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic8 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space))) (fact15 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic10 (Finite TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space))) (fact81 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic25 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space))) (fact24 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic50 (CompactSpace TopologyByExample.Helly.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (TopologyByExample.FSpace TopologyByExample.Helly.Space) (Finite TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4)) (fact2 branchAxiom1 branchAxiom2 branchAxiom3) (fact6 branchAxiom1 branchAxiom2 branchAxiom3) (fact82 branchAxiom1 branchAxiom2 branchAxiom3) (fact83 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.FSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h171 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h172 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic122 _ _ _ («conditional_rule.product-f-space-factors» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact84 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h176 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h175 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) h176 (fact27 branchAxiom1 branchAxiom2 branchAxiom3)
  exact h175
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(∃ o : LinearOrder ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) _ o.toPreorder) :=
  have _h177 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h178 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic123 _ _ _ _ _ («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact2 branchAxiom1 branchAxiom2 branchAxiom3) (fact86 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic31 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space))) (fact49 branchAxiom1 branchAxiom2 branchAxiom3) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h183 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h184 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic29 _ _ _ («conditional_rule.product-dyadic» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact88 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic38 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2)) (fact56 branchAxiom1 branchAxiom2 branchAxiom3) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h189 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h190 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic29 _ _ _ («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact90 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space))) (fact33 branchAxiom1 branchAxiom2 branchAxiom3) (fact29 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  have _h195 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) := inferInstance
  have _h196 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic29 _ _ _ («conditional_rule.product-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact92 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic1 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CantorCubeOmegaOne.Space)))
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) :=
  propLogic3 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)))) (fact94 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space))) (fact96 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space))) (fact97 branchAxiom1 branchAxiom2 branchAxiom3)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) :=
  propLogic119 (PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) (PreconnectedSpace TopologyByExample.Helly.Space) (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space))) (Y := (TopologyByExample.Helly.Space))) (fact95 branchAxiom1 branchAxiom2 branchAxiom3) (fact98 branchAxiom1 branchAxiom2 branchAxiom3)
end conditionalProof180
open conditionalProof180 in
theorem conditionalWitness180 (branchAxiom1 : ¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) (branchAxiom2 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (branchAxiom3 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : (CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) ∧ (T2Space ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) ∧ (¬(Finite ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.CantorCubeOmegaOne.Space)) × (TopologyByExample.Helly.Space))) :=
  ⟨(fact3 branchAxiom1 branchAxiom2 branchAxiom3), (fact7 branchAxiom1 branchAxiom2 branchAxiom3), (fact14 branchAxiom1 branchAxiom2 branchAxiom3), (fact17 branchAxiom1 branchAxiom2 branchAxiom3), (fact20 branchAxiom1 branchAxiom2 branchAxiom3), (fact26 branchAxiom1 branchAxiom2 branchAxiom3), (fact30 branchAxiom1 branchAxiom2 branchAxiom3), (fact34 branchAxiom1 branchAxiom2 branchAxiom3), (fact35 branchAxiom1 branchAxiom2 branchAxiom3), (fact37 branchAxiom1 branchAxiom2 branchAxiom3), (fact41 branchAxiom1 branchAxiom2 branchAxiom3), (fact44 branchAxiom1 branchAxiom2 branchAxiom3), (fact46 branchAxiom1 branchAxiom2 branchAxiom3), (fact40 branchAxiom1 branchAxiom2 branchAxiom3), (fact54 branchAxiom1 branchAxiom2 branchAxiom3), (fact60 branchAxiom1 branchAxiom2 branchAxiom3), (fact61 branchAxiom1 branchAxiom2 branchAxiom3), (fact65 branchAxiom1 branchAxiom2 branchAxiom3), (fact67 branchAxiom1 branchAxiom2 branchAxiom3), (fact69 branchAxiom1 branchAxiom2 branchAxiom3), (fact70 branchAxiom1 branchAxiom2 branchAxiom3), (fact72 branchAxiom1 branchAxiom2 branchAxiom3), (fact77 branchAxiom1 branchAxiom2 branchAxiom3), (fact80 branchAxiom1 branchAxiom2 branchAxiom3), (fact85 branchAxiom1 branchAxiom2 branchAxiom3), (fact87 branchAxiom1 branchAxiom2 branchAxiom3), (fact89 branchAxiom1 branchAxiom2 branchAxiom3), (fact91 branchAxiom1 branchAxiom2 branchAxiom3), (fact93 branchAxiom1 branchAxiom2 branchAxiom3), (fact99 branchAxiom1 branchAxiom2 branchAxiom3)⟩

end TopologyByExample.Generated.SliceCheckConditionalCompactHausdorff00
