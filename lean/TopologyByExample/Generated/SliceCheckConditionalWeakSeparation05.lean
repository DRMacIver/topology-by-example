/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalWeakSeparationCore
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.FedorchukSpine
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Conditional witness shard 05 for `weak-separation`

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

namespace TopologyByExample.Generated.SliceCheckConditionalWeakSeparation05
open TopologyByExample.Generated.SliceCheckConditionalWeakSeparationCore

namespace conditionalProof1
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSquare TopologyByExample.CrossFan := TopologyByExample.CrossFan.instKCSquare
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace TopologyByExample.CrossFan :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan :=
  propLogic5 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.CrossFan :=
  propLogic6 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact2 branchAxiom1) (fact7 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DoubleFedorchuk.not_coherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_t2Space
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_countablyCompactSpace
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.CrossFan) :=
  propLogic11 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact16 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.CrossFan := TopologyByExample.CrossFan.instFrechetUrysohnSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CrossFan) :=
  propLogic11 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.CrossFan) :=
  propLogic11 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CrossFan) :=
  propLogic13 _ _ _ (fact20 branchAxiom1) (fact22 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CrossFan) :=
  propLogic21 _ _ _ (fact3 branchAxiom1) (fact23 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact24 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WellFilteredSpace TopologyByExample.CrossFan :=
  propLogic5 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace TopologyByExample.CrossFan :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace TopologyByExample.CrossFan) :=
  propLogic31 _ _ _ _ _ (fact3 branchAxiom1) (fact26 branchAxiom1) (fact27 branchAxiom1) (fact14 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact28 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact9 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic23 _ _ _ (fact7 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact31 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact33 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.CrossFan) :=
  propLogic21 _ _ _ (fact2 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact35 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact23 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.CrossFan :=
  propLogic5 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan :=
  propLogic6 _ _ (fact38 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CrossFan)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact39 branchAxiom1) (fact40 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
end conditionalProof1
open conditionalProof1 in
theorem conditionalWitness1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  ⟨(fact5 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact25 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact41 branchAxiom1)⟩

namespace conditionalProof2
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.Appert :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.Appert :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact2 branchAxiom1) (fact3 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace TopologyByExample.Appert :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Appert :=
  propLogic5 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact6 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DoubleFedorchuk.not_coherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact11 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact13 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact15 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic11 _ _ (fact18 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic12 _ _ _ _ (fact17 branchAxiom1) (fact2 branchAxiom1) (fact19 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic11 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact21 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable TopologyByExample.Appert := inferInstance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace TopologyByExample.Appert :=
  propLogic5 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic19 _ _ _ (fact24 branchAxiom1) (fact21 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact25 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact27 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogic11 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact29 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic0 _ _ _ (fact17 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace TopologyByExample.Appert) :=
  propLogic23 _ _ _ (fact32 branchAxiom1) (fact19 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact33 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic19 _ _ _ (fact32 branchAxiom1) (fact19 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact35 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic11 _ _ (fact35 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact37 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact32 branchAxiom1) (fact7 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Appert :=
  propLogic5 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.Appert :=
  propLogic6 _ _ (fact40 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact41 branchAxiom1) (fact42 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
end conditionalProof2
open conditionalProof2 in
theorem conditionalWitness2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  ⟨(fact4 branchAxiom1), (fact9 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact22 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact34 branchAxiom1), (fact36 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact43 branchAxiom1)⟩

namespace conditionalProof8
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSquare TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instKCSquare
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace TopologyByExample.OrdinalFan :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OrdinalFan :=
  propLogic5 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.OrdinalFan :=
  propLogic6 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact2 branchAxiom1) (fact7 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DoubleFedorchuk.not_coherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space TopologyByExample.OrdinalFan) := TopologyByExample.OrdinalFan.not_t2Space
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.OrdinalFan) :=
  propLogic33 _ _ _ (fact0 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic18 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instCountablyCompactSpace
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact19 branchAxiom1) (fact21 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact23 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WellFilteredSpace TopologyByExample.OrdinalFan :=
  propLogic5 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace TopologyByExample.OrdinalFan :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace TopologyByExample.OrdinalFan) :=
  propLogic31 _ _ _ _ _ (fact3 branchAxiom1) (fact25 branchAxiom1) (fact26 branchAxiom1) (fact16 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic18 _ _ _ (fact27 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact9 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic23 _ _ _ (fact7 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact30 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact32 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic21 _ _ _ (fact7 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact34 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instFrechetUrysohnSpace
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OrdinalFan) :=
  propLogic11 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.OrdinalFan) :=
  propLogic11 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OrdinalFan) :=
  propLogic13 _ _ _ (fact36 branchAxiom1) (fact38 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic18 _ _ _ (fact39 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace TopologyByExample.OrdinalFan :=
  propLogic5 _ _ (fact36 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.OrdinalFan :=
  propLogic6 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OrdinalFan)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact42 branchAxiom1) (fact43 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
end conditionalProof8
open conditionalProof8 in
theorem conditionalWitness8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  ⟨(fact5 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact18 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact35 branchAxiom1), (fact40 branchAxiom1), (fact44 branchAxiom1)⟩

namespace conditionalProof12
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact1 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact5 branchAxiom1) (fact7 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DoubleFedorchuk.not_coherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic18 _ _ _ (fact16 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.countablyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact18 branchAxiom1) (fact20 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact22 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.locallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.locallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact24 branchAxiom1) (fact25 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact9 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic23 _ _ _ (fact7 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact28 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact30 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic21 _ _ _ (fact7 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact32 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact4 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact35 branchAxiom1) (fact36 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
end conditionalProof12
open conditionalProof12 in
theorem conditionalWitness12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (CountablyCompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (LocallyCompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  ⟨(fact3 branchAxiom1), (fact8 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact17 branchAxiom1), (fact21 branchAxiom1), (fact23 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact34 branchAxiom1), (fact37 branchAxiom1)⟩

namespace conditionalProof15
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace ℚ := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ℚ :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ℚ :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (OnePoint ℚ) :=
  propLogic40 _ _ (fact2 branchAxiom1) («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace ℚ :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint ℚ) :=
  propLogic41 _ _ (fact6 branchAxiom1) («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact7 branchAxiom1) (fact9 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DoubleFedorchuk.not_coherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-kc-square» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact16 branchAxiom1) («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (OnePoint ℚ) :=
  propLogic42 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact18 branchAxiom1) (fact19 branchAxiom1) («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (OnePoint ℚ) :=
  propLogic5 _ _ (fact18 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint ℚ)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact21 branchAxiom1) (fact22 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact24 branchAxiom1) («conditional_rule.sum-anticompact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ℚ) :=
  propLogic11 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic43 _ _ _ _ _ _ _ _ _ _ (fact27 branchAxiom1) («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact28 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact11 branchAxiom1) («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic23 _ _ _ (fact9 branchAxiom1) (fact12 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact31 branchAxiom1) («conditional_rule.sum-sequential» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact33 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic21 _ _ _ (fact9 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact35 branchAxiom1) («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology ℚ :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace ℚ :=
  propLogic5 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ℚ) :=
  propLogic11 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic13 _ _ _ (fact38 branchAxiom1) (fact39 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence ℚ :=
  propLogic44 _ _ _ (fact2 branchAxiom1) (fact40 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (ℚ)) (h2 := h2))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint ℚ) :=
  propLogic6 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint ℚ)) :=
  propLogic45 _ _ (fact42 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint ℚ)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact43 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (OnePoint ℚ) :=
  propLogic5 _ _ (fact45 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (OnePoint ℚ)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (OnePoint ℚ) :=
  propLogic6 _ _ (fact46 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint ℚ)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact47 branchAxiom1) (fact48 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
end conditionalProof15
open conditionalProof15 in
theorem conditionalWitness15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (CountablyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  ⟨(fact5 branchAxiom1), (fact10 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact17 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1), (fact36 branchAxiom1), (fact44 branchAxiom1), (fact49 branchAxiom1)⟩

namespace conditionalProof21
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.coNot_kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic1 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic1 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic5 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic21 _ _ _ (fact2 branchAxiom1) (fact4 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coLocallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCoherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic23 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic11 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic21 _ _ _ (fact3 branchAxiom1) (fact6 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCountablyTightSpace branchAxiom1
end conditionalProof21
open conditionalProof21 in
theorem conditionalWitness21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(T2Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (CompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) ∧ (CountablyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) ∧ (¬(SequentialSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(FirstCountableTopology (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  ⟨(fact2 branchAxiom1), (fact3 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact7 branchAxiom1), (fact8 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact11 branchAxiom1), (fact12 branchAxiom1), (fact13 branchAxiom1), (fact14 branchAxiom1), (fact0 branchAxiom1), (fact15 branchAxiom1)⟩

namespace conditionalProof25
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space Circle :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space Circle :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (Circle × Circle) :=
  propLogic14 _ _ (fact2 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic5 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic6 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact3 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (Circle × Circle) :=
  propLogic14 _ _ (fact1 branchAxiom1) (fact1 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic6 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (Circle × Circle) :=
  propLogic5 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Circle × Circle)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic5 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact10 branchAxiom1) (fact12 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact9 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.FedorchukSpine.Space branchAxiom1)) := TopologyByExample.FedorchukSpine.not_t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact15 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact16 branchAxiom1) («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace Circle := TopologyByExample.Circle.compactSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (Circle × Circle) :=
  propLogic14 _ _ (fact20 branchAxiom1) (fact20 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact21 branchAxiom1) (fact15 branchAxiom1) («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace Circle :=
  propLogic5 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (Circle × Circle) :=
  propLogic35 _ _ _ (fact20 branchAxiom1) (fact23 branchAxiom1) («conditional_rule.product-countably-compact-compact-factor» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic5 _ _ (fact15 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact24 branchAxiom1) (fact25 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic32 _ _ _ (fact6 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact27 branchAxiom1) («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WellFilteredSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic5 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic6 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic31 _ _ _ _ _ (fact6 branchAxiom1) (fact29 branchAxiom1) (fact30 branchAxiom1) (fact16 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact31 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic6 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact33 branchAxiom1) (fact30 branchAxiom1) («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic11 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic11 _ _ (fact35 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic23 _ _ _ (fact4 branchAxiom1) (fact36 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact37 branchAxiom1) («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic19 _ _ _ (fact4 branchAxiom1) (fact36 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact39 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic21 _ _ _ (fact12 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic8 _ _ _ (fact41 branchAxiom1) («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace Circle :=
  propLogic5 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology Circle) :=
  propLogic11 _ _ (fact45 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic13 _ _ _ (fact44 branchAxiom1) (fact46 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
@[nolint unusedArguments]
theorem condition48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty Circle := by
  have h84 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h84
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h85 : Nonempty Circle := (condition48 branchAxiom1)
  have _h86 : Nonempty Circle := (condition48 branchAxiom1)
  propLogic17 _ _ (fact47 branchAxiom1) («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (Circle × Circle)) :=
  propLogic11 _ _ (fact49 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle × Circle)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact50 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology Circle :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace Circle :=
  propLogic5 _ _ (fact52 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace Circle :=
  propLogic5 _ _ (fact53 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace Circle :=
  propLogic6 _ _ (fact54 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic37 _ _ _ _ (fact20 branchAxiom1) (fact1 branchAxiom1) (fact55 branchAxiom1) (fact55 branchAxiom1) («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic9 _ _ _ (fact56 branchAxiom1) (fact57 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
end conditionalProof25
open conditionalProof25 in
theorem conditionalWitness25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  ⟨(fact7 branchAxiom1), (fact13 branchAxiom1), (fact14 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact22 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact51 branchAxiom1), (fact58 branchAxiom1)⟩

namespace conditionalProof39
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic5 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSquare (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic5 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) := TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic11 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic46 _ _ _ _ (fact5 branchAxiom1) (fact0 branchAxiom1) (fact8 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic11 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic33 _ _ _ (fact5 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic5 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic28 _ _ _ (fact0 branchAxiom1) (fact12 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic28 _ _ _ (fact13 branchAxiom1) (fact12 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic6 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic11 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  propLogic13 _ _ _ (fact17 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) := TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact branchAxiom1
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1) :=
  propLogic6 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)))
end conditionalProof39
open conditionalProof39 in
theorem conditionalWitness39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.KCSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.KCSquare (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (CountablyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (LocallyCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) ∧ (¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(FirstCountableTopology (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact branchAxiom1)) :=
  ⟨(fact1 branchAxiom1), (fact3 branchAxiom1), (fact2 branchAxiom1), (fact4 branchAxiom1), (fact0 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact11 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact7 branchAxiom1), (fact8 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalWeakSeparation05
