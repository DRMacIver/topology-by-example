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
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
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
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
# Conditional witness shard 05 for `other-properties`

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

namespace TopologyByExample.Generated.SliceCheckConditionalOtherProperties05
open TopologyByExample.Generated.SliceCheckConditionalOtherPropertiesCore

namespace conditionalProof35
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h5 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h5
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h5
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic30 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(T0Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t0» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (T0Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (T0Space (WithTopology Bool ⊤)))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)) : T0Space (WithTopology Bool ⊤))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(T1Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (T1Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (T1Space (WithTopology Bool ⊤)))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : Countable (WithTopology Bool ⊤) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic58 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact7 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic53 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)) : TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤))) (fact6 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(T2Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (T2Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (T2Space (WithTopology Bool ⊤)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(T25Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-urysohn» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (T25Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (T25Space (WithTopology Bool ⊤)))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 (RegularSpace TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)) : RegularSpace TopologyByExample.FranklinRajagopalan)) (fact13 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-regular» (X := (TopologyByExample.FranklinRajagopalan)) : (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (RegularSpace TopologyByExample.FranklinRajagopalan))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 (RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)) : ZeroDimensionalSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyRegularSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)) : CompletelyRegularSpace (WithTopology Bool ⊤))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompletelyRegularSpace (WithTopology Bool ⊤)) (RegularSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)) : RegularSpace (WithTopology Bool ⊤))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-regular» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (RegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (RegularSpace (WithTopology Bool ⊤)))) (fact17 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 (CompletelyRegularSpace TopologyByExample.FranklinRajagopalan) (RegularSpace TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan)) (fact15 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) : (CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (CompletelyRegularSpace TopologyByExample.FranklinRajagopalan))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic45 _ _ ((«conditional_rule.uniform-cone-completely-regular» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-regular» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (CompletelyRegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (CompletelyRegularSpace (WithTopology Bool ⊤)))) (fact24 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : NormalSpace (ℕ → TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalanPower.instNormalSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) : (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (SeqCompactSpace TopologyByExample.FranklinRajagopalan))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic0 (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic4 (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : NormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic46 _ _ _ ((«conditional_rule.uniform-cone-normal-countably-paracompact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((NormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (NormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))))) (fact26 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 (NormalSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)) : NormalSpace (WithTopology Bool ⊤))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : NormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (NormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (NormalSpace (WithTopology Bool ⊤)))) (fact31 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-completely-normal-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((CompletelyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (CompletelyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (CompletelyNormalSpace (WithTopology Bool ⊤)))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic3 (CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (PerfectlyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic48 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (PerfectlyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (PerfectlyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (PerfectlyNormalSpace (WithTopology Bool ⊤)))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  have _h71 : Nonempty (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) := inferInstance
  have h73 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h73
  have _h72 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h73
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : ((PreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  have _h76 : Nonempty (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) := inferInstance
  have h78 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h78
  have _h77 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h78
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-path-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan)) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic18 (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) (PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) : PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan)) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic18 (DiscreteTopology TopologyByExample.FranklinRajagopalan) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan)) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic41 (PreconnectedSpace TopologyByExample.FranklinRajagopalan) (DiscreteTopology TopologyByExample.FranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)) : DiscreteTopology TopologyByExample.FranklinRajagopalan)) (fact44 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic49 _ _ _ ((«conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) : ((LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (LocallyConnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (PreconnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) → (PreconnectedSpace TopologyByExample.FranklinRajagopalan) → (LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-locally-connected-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((LocallyConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (LocallyConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (LocallyConnectedSpace (WithTopology Bool ⊤)))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan)) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic3 (CompactSpace TopologyByExample.FranklinRajagopalan) (Finite TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(Subsingleton TopologyByExample.FranklinRajagopalan) :=
  propLogic3 (Finite TopologyByExample.FranklinRajagopalan) (Subsingleton TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)) : Finite TopologyByExample.FranklinRajagopalan)) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic19 (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan) (Subsingleton TopologyByExample.FranklinRajagopalan) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.FranklinRajagopalan)) : Subsingleton TopologyByExample.FranklinRajagopalan)) (fact52 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic50 _ _ _ ((«conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) : ((LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan) → (LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((LocallyPathConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (LocallyPathConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (LocallyPathConnectedSpace (WithTopology Bool ⊤)))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)) : PreconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic64 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic30 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)) : DiscreteTopology (WithTopology Bool ⊤))) (fact60 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (TotallyDisconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TotallyDisconnectedSpace (WithTopology Bool ⊤)))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (TotallySeparatedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-separated» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (TotallySeparatedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TotallySeparatedSpace (WithTopology Bool ⊤)))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic23 _ ((«conditional_rule.uniform-cone-path-connected» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))))))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 (PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) : PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(IndiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic18 (IndiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) : PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (IndiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) : IndiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact67 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (ZeroDimensionalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (ZeroDimensionalSpace (WithTopology Bool ⊤)))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) :=
  (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic51 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (FirstCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 (FirstCountableTopology (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)) : FirstCountableTopology (WithTopology Bool ⊤))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FirstCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (FirstCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (FirstCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (FirstCountableTopology (WithTopology Bool ⊤)))) (fact72 branchAxiom1) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic52 (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) (RegularSpace TopologyByExample.FranklinRajagopalan) (SecondCountableTopology TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ _ _ ↦ («conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan)) (fact15 branchAxiom1) (fact13 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) : (SecondCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (SecondCountableTopology TopologyByExample.FranklinRajagopalan))) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((SecondCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (SecondCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (SecondCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (SecondCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (SecondCountableTopology (WithTopology Bool ⊤)))) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-separable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic51 _ _ ((«conditional_rule.uniform-cone-separable» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic4 (SecondCountableTopology (WithTopology Bool ⊤)) (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)) : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)))) (fact82 branchAxiom1) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan)) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic53 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) (fact85 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic31 _ _ ((«conditional_rule.countable-power-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) : ((LindelofSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (LindelofSpace TopologyByExample.FranklinRajagopalan)))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic48 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (LindelofSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (LindelofSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-lindelof» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (LindelofSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (LindelofSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (LindelofSpace (WithTopology Bool ⊤)))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-compact» (X := (TopologyByExample.FranklinRajagopalan)) : (CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (CompactSpace TopologyByExample.FranklinRajagopalan))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-compact-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((CompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (CompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (CompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (CompactSpace (WithTopology Bool ⊤)))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic54 _ _ ((«conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (CompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((CompactSpace TopologyByExample.FranklinRajagopalan) → (SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic48 _ _ ((«conditional_rule.uniform-cone-sigma-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (SigmaCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sigma-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (SigmaCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (SigmaCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (SigmaCompactSpace (WithTopology Bool ⊤)))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic51 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (CountablyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompactSpace (WithTopology Bool ⊤)) (CountablyCompactSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)) : CountablyCompactSpace (WithTopology Bool ⊤))) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (CountablyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (CountablyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (CountablyCompactSpace (WithTopology Bool ⊤)))) (fact98 branchAxiom1) (fact100 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic51 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (SeqCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic36 (CompactSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (SeqCompactSpace (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)) : SeqCompactSpace (WithTopology Bool ⊤))) (fact99 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (SeqCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (SeqCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (SeqCompactSpace (WithTopology Bool ⊤)))) (fact102 branchAxiom1) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic39 _ _ ((«conditional_rule.uniform-cone-weakly-locally-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (WithTopology Bool ⊤)) : (WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)))) (fact105 branchAxiom1)
end conditionalProof35
open conditionalProof35 in
theorem conditionalWitness35 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : (¬(T0Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T1Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T2Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T25Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (RegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ∧ (NormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (FirstCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(LindelofSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(CompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) ∧ (CountablyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ∧ (SeqCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (WithTopology Bool ⊤)))) :=
  ⟨(fact3 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact21 branchAxiom1), (fact25 branchAxiom1), (fact34 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact51 branchAxiom1), (fact59 branchAxiom1), (fact63 branchAxiom1), (fact65 branchAxiom1), (fact70 branchAxiom1), (fact75 branchAxiom1), (fact79 branchAxiom1), (fact84 branchAxiom1), (fact89 branchAxiom1), (fact91 branchAxiom1), (fact94 branchAxiom1), (fact97 branchAxiom1), (fact101 branchAxiom1), (fact104 branchAxiom1), (fact106 branchAxiom1)⟩

namespace conditionalProof37
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan) (T0Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)) : T0Space TopologyByExample.FranklinRajagopalan)) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T0Space (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-t0» (X := (TopologyByExample.FranklinRajagopalan)) : (T0Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T0Space TopologyByExample.FranklinRajagopalan))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T0Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic45 _ _ ((«conditional_rule.uniform-cone-t0» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((T0Space (ℕ → TopologyByExample.FranklinRajagopalan)) → (T0Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) ∧ ((T0Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (T0Space (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T2Space unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (unitInterval)) : T2Space unitInterval)) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T1Space unitInterval :=
  propLogic0 (T1Space unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (unitInterval)) : T1Space unitInterval)) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T0Space unitInterval :=
  propLogic0 (T0Space unitInterval) (T1Space unitInterval) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (unitInterval)) : T0Space unitInterval)) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T0Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t0» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (T0Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (T0Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (T0Space unitInterval))) (fact3 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)) : T1Space TopologyByExample.FranklinRajagopalan)) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T1Space (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-t1» (X := (TopologyByExample.FranklinRajagopalan)) : (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T1Space TopologyByExample.FranklinRajagopalan))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T1Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic45 _ _ ((«conditional_rule.uniform-cone-t1» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) → (T1Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) ∧ ((T1Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (T1Space (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T1Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (T1Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (T1Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (T1Space unitInterval))) (fact12 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T2Space (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-t2» (X := (TopologyByExample.FranklinRajagopalan)) : (T2Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T2Space TopologyByExample.FranklinRajagopalan))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 (T2Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (T2Space (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : T2Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T2Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (T2Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (T2Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (T2Space unitInterval))) (fact15 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan) (T25Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) : T25Space TopologyByExample.FranklinRajagopalan)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T25Space (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) : (T25Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T25Space TopologyByExample.FranklinRajagopalan))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T25Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic45 _ _ ((«conditional_rule.uniform-cone-urysohn» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((T25Space (ℕ → TopologyByExample.FranklinRajagopalan)) → (T25Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) ∧ ((T25Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (T25Space (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SubmetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)) : TopologyByExample.SubmetrizableSpace unitInterval)) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace unitInterval) (TopologyByExample.SubmetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)) : TopologyByExample.FunctionallyHausdorffSpace unitInterval)) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T25Space unitInterval :=
  propLogic4 (TopologyByExample.FunctionallyHausdorffSpace unitInterval) (T25Space unitInterval) (fun _ ↦ («conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)) : T25Space unitInterval)) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T25Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-urysohn» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (T25Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (T25Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (T25Space unitInterval))) (fact20 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 (RegularSpace TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)) : RegularSpace TopologyByExample.FranklinRajagopalan)) (fact9 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-regular» (X := (TopologyByExample.FranklinRajagopalan)) : (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (RegularSpace TopologyByExample.FranklinRajagopalan))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 (RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (RegularSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (unitInterval)) : RegularSpace unitInterval)) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-regular» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (RegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (RegularSpace unitInterval))) (fact28 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 (CompletelyRegularSpace TopologyByExample.FranklinRajagopalan) (RegularSpace TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan)) (fact26 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) : (CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (CompletelyRegularSpace TopologyByExample.FranklinRajagopalan))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic45 _ _ ((«conditional_rule.uniform-cone-completely-regular» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)) : WeaklyLocallyCompactSpace unitInterval)) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace unitInterval :=
  propLogic5 (CompletelyRegularSpace unitInterval) (RegularSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)) : CompletelyRegularSpace unitInterval)) (fact29 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-regular» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (CompletelyRegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (CompletelyRegularSpace unitInterval))) (fact33 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : NormalSpace (ℕ → TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalanPower.instNormalSpace
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) : (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (SeqCompactSpace TopologyByExample.FranklinRajagopalan))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic0 (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic4 (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : NormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic46 _ _ _ ((«conditional_rule.uniform-cone-normal-countably-paracompact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((NormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (NormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))))) (fact38 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h76 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h75 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h76 (fact44 branchAxiom1)
    exact h75
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : NormalSpace unitInterval :=
  propLogic4 (CompletelyNormalSpace unitInterval) (NormalSpace unitInterval) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (unitInterval)) : NormalSpace unitInterval)) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : NormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (NormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (NormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (NormalSpace unitInterval))) (fact43 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-completely-normal-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((CompletelyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (CompletelyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (CompletelyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (CompletelyNormalSpace unitInterval))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic3 (CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (PerfectlyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic48 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (PerfectlyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (PerfectlyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (PerfectlyNormalSpace unitInterval))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  have _h90 : Nonempty (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) := inferInstance
  have _h91 : Nonempty unitInterval := inferInstance
  propLogic11 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : ((PreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) → False)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  have _h94 : Nonempty (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) := inferInstance
  have _h95 : Nonempty unitInterval := inferInstance
  propLogic11 _ ((«conditional_rule.sum-not-path-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) → False)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic18 (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) (PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) : PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan)) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic18 (DiscreteTopology TopologyByExample.FranklinRajagopalan) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan)) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic41 (PreconnectedSpace TopologyByExample.FranklinRajagopalan) (DiscreteTopology TopologyByExample.FranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)) : DiscreteTopology TopologyByExample.FranklinRajagopalan)) (fact56 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic49 _ _ _ ((«conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) : ((LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (LocallyConnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (PreconnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) → (PreconnectedSpace TopologyByExample.FranklinRajagopalan) → (LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-locally-connected-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((LocallyConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (LocallyConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (LocallyConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (LocallyConnectedSpace unitInterval))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan)) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic3 (CompactSpace TopologyByExample.FranklinRajagopalan) (Finite TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(Subsingleton TopologyByExample.FranklinRajagopalan) :=
  propLogic3 (Finite TopologyByExample.FranklinRajagopalan) (Subsingleton TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)) : Finite TopologyByExample.FranklinRajagopalan)) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic19 (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan) (Subsingleton TopologyByExample.FranklinRajagopalan) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.FranklinRajagopalan)) : Subsingleton TopologyByExample.FranklinRajagopalan)) (fact64 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic50 _ _ _ ((«conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) : ((LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan) → (LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((LocallyPathConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (LocallyPathConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (LocallyPathConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (LocallyPathConnectedSpace unitInterval))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic23 _ ((«conditional_rule.uniform-cone-path-connected» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))))))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 (PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) : PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic18 (DiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (DiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (TotallyDisconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) : DiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact73 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (TotallyDisconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (TotallyDisconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TotallyDisconnectedSpace unitInterval))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (TotallySeparatedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) : TotallyDisconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-totally-separated» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (TotallySeparatedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (TotallySeparatedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TotallySeparatedSpace unitInterval))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(IndiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic18 (IndiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) : PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (IndiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) : IndiscreteTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact73 branchAxiom1) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (ZeroDimensionalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (ZeroDimensionalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (ZeroDimensionalSpace unitInterval))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) :=
  (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic51 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (FirstCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FirstCountableTopology unitInterval :=
  propLogic0 (FirstCountableTopology unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)) : FirstCountableTopology unitInterval)) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FirstCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (FirstCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (FirstCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (FirstCountableTopology unitInterval))) (fact85 branchAxiom1) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic52 (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) (RegularSpace TopologyByExample.FranklinRajagopalan) (SecondCountableTopology TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ _ _ ↦ («conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan)) (fact26 branchAxiom1) (fact9 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) : (SecondCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (SecondCountableTopology TopologyByExample.FranklinRajagopalan))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((SecondCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (SecondCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (SecondCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (SecondCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (SecondCountableTopology unitInterval))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-separable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan))) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic51 _ _ ((«conditional_rule.uniform-cone-separable» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (unitInterval)) : CountablyCompactSpace unitInterval)) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)) : TopologyByExample.SigmaLocallyFiniteBase unitInterval)) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SecondCountableTopology unitInterval :=
  propLogic25 (CountablyCompactSpace unitInterval) (SecondCountableTopology unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)) : SecondCountableTopology unitInterval)) (fact95 branchAxiom1) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4 (SecondCountableTopology unitInterval) (TopologicalSpace.SeparableSpace unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (unitInterval)) : TopologicalSpace.SeparableSpace unitInterval)) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TopologicalSpace.SeparableSpace unitInterval))) (fact94 branchAxiom1) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan)) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic53 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) (fact100 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic31 _ _ ((«conditional_rule.countable-power-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) : ((LindelofSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (LindelofSpace TopologyByExample.FranklinRajagopalan)))) (fact101 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic48 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (LindelofSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (LindelofSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-lindelof» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (LindelofSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (LindelofSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (LindelofSpace unitInterval))) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TopologicalSpace.MetrizableSpace unitInterval))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-compact» (X := (TopologyByExample.FranklinRajagopalan)) : (CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (CompactSpace TopologyByExample.FranklinRajagopalan))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic47 _ _ ((«conditional_rule.uniform-cone-compact-reflection» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((CompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (CompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (CompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (CompactSpace unitInterval))) (fact107 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic54 _ _ ((«conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (CompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((CompactSpace TopologyByExample.FranklinRajagopalan) → (SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic48 _ _ ((«conditional_rule.uniform-cone-sigma-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (SigmaCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact109 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sigma-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (SigmaCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (SigmaCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (SigmaCompactSpace unitInterval))) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic51 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (CountablyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (CountablyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (CountablyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (CountablyCompactSpace unitInterval))) (fact112 branchAxiom1) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic51 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : (SeqCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ↔ (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h210 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h209 : SeqCompactSpace unitInterval := propLogic35 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) h210 (fact44 branchAxiom1) (fact95 branchAxiom1)
    exact h209
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (SeqCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (SeqCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (SeqCompactSpace unitInterval))) (fact114 branchAxiom1) (fact115 branchAxiom1)
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  propLogic39 _ _ ((«conditional_rule.uniform-cone-weakly-locally-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : ((CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) → (CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) (Y := (unitInterval)) : (WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (WeaklyLocallyCompactSpace unitInterval))) (fact117 branchAxiom1)
end conditionalProof37
open conditionalProof37 in
theorem conditionalWitness37 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : (T0Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (T1Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (T2Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (T25Space ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (RegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (CompletelyRegularSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (NormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (FirstCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (¬(LindelofSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) ∧ (CountablyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval))) ∧ (¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (ℕ → TopologyByExample.FranklinRajagopalan)) ⊕ (unitInterval)))) :=
  ⟨(fact8 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact24 branchAxiom1), (fact30 branchAxiom1), (fact37 branchAxiom1), (fact47 branchAxiom1), (fact50 branchAxiom1), (fact53 branchAxiom1), (fact54 branchAxiom1), (fact55 branchAxiom1), (fact63 branchAxiom1), (fact71 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact83 branchAxiom1), (fact87 branchAxiom1), (fact91 branchAxiom1), (fact99 branchAxiom1), (fact104 branchAxiom1), (fact105 branchAxiom1), (fact108 branchAxiom1), (fact111 branchAxiom1), (fact113 branchAxiom1), (fact116 branchAxiom1), (fact118 branchAxiom1)⟩

namespace conditionalProof44
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-t0» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-t1» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic4 (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic5 (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic35 (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact2 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic4 (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic25 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic25 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic28 _ _ _ ((«conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))))) (fact15 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic23 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic0 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic4 (LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ ↦ («conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by exact TopologyByExample.SuslinProductCone.interval_not_separable branchAxiom1
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact26 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic17 (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact25 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic18 (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) : DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact22 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) : TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic30 (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact24 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic25 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact26 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  have _h82 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable branchAxiom1
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  first
  | infer_instance
  |
    have h90 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    have h89 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic35 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h90 (fact49 branchAxiom1) (fact26 branchAxiom1)
    exact h89
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))))) (fact6 branchAxiom1)
end conditionalProof44
open conditionalProof44 in
theorem conditionalWitness44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  ⟨(fact3 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact11 branchAxiom1), (fact14 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact19 branchAxiom1), (fact22 branchAxiom1), (fact21 branchAxiom1), (fact24 branchAxiom1), (fact32 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact45 branchAxiom1), (fact34 branchAxiom1), (fact46 branchAxiom1), (fact47 branchAxiom1), (fact48 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalOtherProperties05
