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
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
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
# Conditional witness shard 06 for `weak-separation`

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

namespace TopologyByExample.Generated.SliceCheckConditionalWeakSeparation06
open TopologyByExample.Generated.SliceCheckConditionalWeakSeparationCore

namespace conditionalProof5
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact7 branchAxiom1) (fact9 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DoubleFedorchuk.not_coherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic1 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact16 branchAxiom1) («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h33 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h33
  have h34 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h33
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h34
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h33
    let h_infinite := h34
    exact (Infinite.not_finite))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic38 _ _ _ (fact0 branchAxiom1) (fact18 branchAxiom1) (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic18 _ _ _ (fact19 branchAxiom1) («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ (fact21 branchAxiom1) (fact19 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic18 _ _ _ (fact22 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact24 branchAxiom1) («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic28 _ _ _ (fact26 branchAxiom1) (fact27 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.locallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact28 branchAxiom1) (fact29 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact11 branchAxiom1) («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic23 _ _ _ (fact9 branchAxiom1) (fact12 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact32 branchAxiom1) («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact34 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic21 _ _ _ (fact9 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact36 branchAxiom1) («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ExtremallyDisconnected (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ _ (fact38 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact39 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact42 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact44 branchAxiom1) (fact45 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
end conditionalProof5
open conditionalProof5 in
theorem conditionalWitness5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  ⟨(fact5 branchAxiom1), (fact10 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact17 branchAxiom1), (fact20 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1), (fact46 branchAxiom1)⟩

namespace conditionalProof10
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.SmallFedorchuk.Space branchAxiom1) := TopologyByExample.SmallFedorchuk.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.SmallFedorchuk.Space branchAxiom1) :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic5 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic6 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1) :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic5 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact7 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.coNot_kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AnticompactSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1) := TopologyByExample.SmallFedorchuk.anticompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) := TopologyByExample.SmallFedorchuk.not_finite branchAxiom1
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact16 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic18 _ _ _ (fact18 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1) := TopologyByExample.SmallFedorchuk.countablyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic5 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact20 branchAxiom1) (fact22 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic21 _ _ _ (fact4 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact24 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) :=
  propLogic10 _ _ _ (fact20 branchAxiom1) (fact18 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) :=
  propLogic12 _ _ _ _ (fact16 branchAxiom1) (fact1 branchAxiom1) (fact27 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) :=
  propLogic11 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic18 _ _ _ (fact29 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCoherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact31 branchAxiom1) (fact32 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic23 _ _ _ (fact8 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact34 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic11 _ _ (fact34 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact36 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic21 _ _ _ (fact8 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact38 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1) :=
  propLogic0 _ _ _ (fact16 branchAxiom1) (fact1 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact40 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.SmallFedorchuk.Space branchAxiom1) := TopologyByExample.SmallFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCountablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact42 branchAxiom1) (fact43 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.SmallFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
end conditionalProof10
open conditionalProof10 in
theorem conditionalWitness10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (CountablyCompactSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(SequentialSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.SmallFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  ⟨(fact5 branchAxiom1), (fact9 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact19 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact30 branchAxiom1), (fact33 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact41 branchAxiom1), (fact44 branchAxiom1)⟩

namespace conditionalProof14
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic5 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic6 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) :=
  propLogic5 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic5 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact7 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.coNot_kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic18 _ _ _ (fact16 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.countablyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic5 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact18 branchAxiom1) (fact20 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic21 _ _ _ (fact4 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact22 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.locallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coLocallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact24 branchAxiom1) (fact25 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) :=
  propLogic6 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) :=
  propLogic6 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCoherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact28 branchAxiom1) (fact29 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic23 _ _ _ (fact8 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact31 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic11 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact33 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic21 _ _ _ (fact8 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic16 _ _ _ (fact35 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact6 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) := TopologyByExample.PuncturedFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCountablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic15 _ _ _ (fact38 branchAxiom1) (fact39 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PuncturedFedorchuk.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
end conditionalProof14
open conditionalProof14 in
theorem conditionalWitness14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (CountablyCompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (LocallyCompactSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(SequentialSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PuncturedFedorchuk.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  ⟨(fact5 branchAxiom1), (fact9 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact17 branchAxiom1), (fact21 branchAxiom1), (fact23 branchAxiom1), (fact26 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1)⟩

namespace conditionalProof33
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.IvanovZdSquare.Space branchAxiom1) := TopologyByExample.IvanovZdSquare.t2Space
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic6 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact3 branchAxiom1) (fact5 branchAxiom1) («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic6 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic5 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact8 branchAxiom1) (fact10 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact7 branchAxiom1) (fact9 branchAxiom1) («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSquare (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSquare (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic6 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact13 branchAxiom1) (fact14 branchAxiom1) («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact2 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h35 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h35
  have h36 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h35
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h36
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h35
    let h_infinite := h36
    exact (Infinite.not_finite))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic38 _ _ _ (fact0 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) :=
  propLogic18 _ _ _ (fact18 branchAxiom1) («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ (fact20 branchAxiom1) (fact18 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) :=
  propLogic18 _ _ _ (fact21 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) := TopologyByExample.IvanovZdSquare.compactSpace
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic5 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.IvanovZdSquare.Space branchAxiom1) ≤ Cardinal.continuum) := TopologyByExample.IvanovZdSquare.not_cardinalityAtMostContinuum
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.IvanovZdSquare.Space branchAxiom1) < Cardinal.continuum) :=
  propLogic1 _ _ (fact25 branchAxiom1) (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) (h1 := h1))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic1 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic21 _ _ _ (fact24 branchAxiom1) (fact27 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact28 branchAxiom1) («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic28 _ _ _ (fact30 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) := TopologyByExample.IvanovZdSquare.zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic6 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic5 _ _ (fact34 branchAxiom1) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic5 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic28 _ _ _ (fact35 branchAxiom1) (fact36 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact32 branchAxiom1) (fact37 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic6 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact39 branchAxiom1) (fact40 branchAxiom1) («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.IvanovZdSquare.Space branchAxiom1) := TopologyByExample.IvanovZdSquare.weightAtMostContinuum
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic29 _ _ _ _ (fact4 branchAxiom1) (fact42 branchAxiom1) (fact25 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact43 branchAxiom1) («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic11 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact45 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic30 _ _ _ _ (fact23 branchAxiom1) (fact4 branchAxiom1) (fact25 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) :=
  propLogic16 _ _ _ (fact47 branchAxiom1) («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ExtremallyDisconnected (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ _ (fact49 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) := TopologyByExample.IvanovZdSquare.not_hasNontrivialConvergentSequence
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) :=
  propLogic27 _ _ _ (fact5 branchAxiom1) (fact51 branchAxiom1) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact50 branchAxiom1) (fact52 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FrechetUrysohnSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact54 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ (fact55 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (WithDiscreteTopology ℝ)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.IvanovZdSquare.Space branchAxiom1) := TopologyByExample.IvanovZdSquare.countablyTightSpace
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact57 branchAxiom1) (fact58 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))
end conditionalProof33
open conditionalProof33 in
theorem conditionalWitness33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) ∧ (TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) ∧ (TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) ∧ (T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.IvanovZdSquare.Space branchAxiom1))) :=
  ⟨(fact6 branchAxiom1), (fact11 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact19 branchAxiom1), (fact22 branchAxiom1), (fact29 branchAxiom1), (fact38 branchAxiom1), (fact41 branchAxiom1), (fact44 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact53 branchAxiom1), (fact59 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalWeakSeparation06
