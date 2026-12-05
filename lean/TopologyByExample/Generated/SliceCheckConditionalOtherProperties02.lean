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
public import TopologyByExample.Operators.PointBlowUp
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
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
public import TopologyByExample.Theorems.ArcConnectedExamples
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
# Conditional witness shard 02 for `other-properties`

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

namespace TopologyByExample.Generated.SliceCheckConditionalOtherProperties02
open TopologyByExample.Generated.SliceCheckConditionalOtherPropertiesCore

namespace conditionalProof0
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic5 (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic35 (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact2 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic25 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact3 branchAxiom1) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic25 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact3 branchAxiom1) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by exact TopologyByExample.SuslinProductCone.interval_not_separable branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic3 (Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Subsingleton (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : Finite (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic19 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Subsingleton (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : Subsingleton (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact13 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic30 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact20 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic17 (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact13 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact12 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact12 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic25 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact20 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  first
  | infer_instance
  |
    have h52 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    have h51 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic35 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h52 (fact32 branchAxiom1) (fact20 branchAxiom1)
    exact h51
end conditionalProof0
open conditionalProof0 in
theorem conditionalWitness0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (¬(SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  ⟨(fact2 branchAxiom1), (fact1 branchAxiom1), (fact0 branchAxiom1), (fact6 branchAxiom1), (fact5 branchAxiom1), (fact8 branchAxiom1), (fact9 branchAxiom1), (fact11 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact15 branchAxiom1), (fact14 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact3 branchAxiom1), (fact29 branchAxiom1), (fact20 branchAxiom1), (fact33 branchAxiom1), (fact4 branchAxiom1)⟩

namespace conditionalProof1
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan) (T0Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)) : T0Space TopologyByExample.FranklinRajagopalan)) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T0Space (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-t0» (X := (TopologyByExample.FranklinRajagopalan)) : (T0Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T0Space TopologyByExample.FranklinRajagopalan))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)) : T1Space TopologyByExample.FranklinRajagopalan)) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T1Space (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-t1» (X := (TopologyByExample.FranklinRajagopalan)) : (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T1Space TopologyByExample.FranklinRajagopalan))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T2Space (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-t2» (X := (TopologyByExample.FranklinRajagopalan)) : (T2Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T2Space TopologyByExample.FranklinRajagopalan))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan) (T25Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) : T25Space TopologyByExample.FranklinRajagopalan)) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : T25Space (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) : (T25Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T25Space TopologyByExample.FranklinRajagopalan))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 (RegularSpace TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)) : RegularSpace TopologyByExample.FranklinRajagopalan)) (fact3 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-regular» (X := (TopologyByExample.FranklinRajagopalan)) : (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (RegularSpace TopologyByExample.FranklinRajagopalan))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 (CompletelyRegularSpace TopologyByExample.FranklinRajagopalan) (RegularSpace TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan)) (fact11 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) : (CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (CompletelyRegularSpace TopologyByExample.FranklinRajagopalan))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : NormalSpace (ℕ → TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalanPower.instNormalSpace
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic3 (CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (PerfectlyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan)) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic18 (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) (PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) : PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan)) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic18 (DiscreteTopology TopologyByExample.FranklinRajagopalan) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan)) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic41 (PreconnectedSpace TopologyByExample.FranklinRajagopalan) (DiscreteTopology TopologyByExample.FranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)) : DiscreteTopology TopologyByExample.FranklinRajagopalan)) (fact18 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-connected» (X := (TopologyByExample.FranklinRajagopalan)) : (PreconnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (PreconnectedSpace TopologyByExample.FranklinRajagopalan))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan)) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic3 (CompactSpace TopologyByExample.FranklinRajagopalan) (Finite TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(Subsingleton TopologyByExample.FranklinRajagopalan) :=
  propLogic3 (Finite TopologyByExample.FranklinRajagopalan) (Subsingleton TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)) : Finite TopologyByExample.FranklinRajagopalan)) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic19 (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan) (Subsingleton TopologyByExample.FranklinRajagopalan) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.FranklinRajagopalan)) : Subsingleton TopologyByExample.FranklinRajagopalan)) (fact24 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic49 _ _ _ ((«conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) : ((LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (LocallyConnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (PreconnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) → (PreconnectedSpace TopologyByExample.FranklinRajagopalan) → (LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic50 _ _ _ ((«conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) : ((LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan)) ∧ ((LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.FranklinRajagopalan) → (LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : (TotallyDisconnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TotallySeparatedSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.FranklinRajagopalan)) : (TotallySeparatedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic63 (T2Space TopologyByExample.FranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan)) (fact3 branchAxiom1) (fact18 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) : (ZeroDimensionalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) :=
  (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic52 (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) (RegularSpace TopologyByExample.FranklinRajagopalan) (SecondCountableTopology TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ _ _ ↦ («conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan)) (fact11 branchAxiom1) (fact3 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) : (SecondCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (SecondCountableTopology TopologyByExample.FranklinRajagopalan))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-separable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan)) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic53 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) (fact42 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(LindelofSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic31 _ _ ((«conditional_rule.countable-power-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) : ((LindelofSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (LindelofSpace TopologyByExample.FranklinRajagopalan)))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic33 _ _ ((«conditional_rule.countable-power-compact» (X := (TopologyByExample.FranklinRajagopalan)) : (CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (CompactSpace TopologyByExample.FranklinRajagopalan))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic54 _ _ ((«conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (CompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((CompactSpace TopologyByExample.FranklinRajagopalan) → (SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) : (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (SeqCompactSpace TopologyByExample.FranklinRajagopalan))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
  propLogic0 (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
  propLogic54 _ _ ((«conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((WeaklyLocallyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (CompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((CompactSpace TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))))) (fact25 branchAxiom1)
end conditionalProof1
open conditionalProof1 in
theorem conditionalWitness1 (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : (T0Space (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (T2Space (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (T25Space (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (CompletelyRegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (NormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (¬(CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (¬(PerfectlyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (¬(PreconnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (¬(LocallyConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TotallyDisconnectedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (TotallySeparatedSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (ZeroDimensionalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (¬(SecondCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (¬(LindelofSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (¬(CompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (¬(SigmaCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))) ∧ (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact9 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact23 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact44 branchAxiom1), (fact45 branchAxiom1), (fact46 branchAxiom1), (fact47 branchAxiom1), (fact49 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1)⟩

namespace conditionalProof3
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  propLogic0 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic2 _ _ ((«conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic3 (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) : T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic3 (T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) : T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic3 (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ («conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) : T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic5 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact0 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic27 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic27 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic36 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact21 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic18 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic41 (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact22 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic38 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic41 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact10 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic2 _ _ ((«conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic18 (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) : TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic2 _ _ ((«conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → False))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic27 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (FirstCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic14 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact8 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic19 (LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact8 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) : PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic15 (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.MetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact0 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic18 (CompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : SigmaCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic38 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (CompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (SigmaCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (SigmaCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic18 (CountablyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic38 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CountablyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (CountablyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 (CountablyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : CountablyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (SeqCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (SeqCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.NyikosDowker.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) → (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact2 branchAxiom1) (fact7 branchAxiom1)
end conditionalProof3
open conditionalProof3 in
theorem conditionalWitness3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  ⟨(fact3 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact9 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact20 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact38 branchAxiom1), (fact41 branchAxiom1), (fact43 branchAxiom1), (fact46 branchAxiom1), (fact47 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact57 branchAxiom1)⟩

namespace conditionalProof7
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : T1Space (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
  propLogic0 (TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic2 _ _ ((«conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → False))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic3 (T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) : T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic3 (T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) : T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic3 (T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) : T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder := by exact ⟨inferInstance, inferInstance⟩
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h17 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h16 : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic4 (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) h17 (fact7 branchAxiom1)
    exact h16
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact8 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact10 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic27 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic27 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic27 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Finite (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic19 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact0 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h46 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1 h2
      let : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h45 : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic35 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) h46 (fact7 branchAxiom1) (fact20 branchAxiom1)
    exact h45
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic55 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact20 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic2 _ _ ((«conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → False))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic18 (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) : TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic2 _ _ ((«conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → False))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic56 (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact9 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic27 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic34 (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ _ ↦ («conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact43 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic38 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic17 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact42 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic38 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic32 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic24 _ _ _ ((«conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) → (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact2 branchAxiom1) (fact9 branchAxiom1)
end conditionalProof7
open conditionalProof7 in
theorem conditionalWitness7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  ⟨(fact3 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact33 branchAxiom1), (fact34 branchAxiom1), (fact36 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact44 branchAxiom1), (fact45 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact51 branchAxiom1)⟩

namespace conditionalProof22
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T0Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T0Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T0Space TopologyByExample.TodorcevicStrongSSpace)) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T0Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-t0» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T0Space TopologyByExample.TodorcevicStrongSSpace) → (T0Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((T0Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (T0Space TopologyByExample.TodorcevicStrongSSpace)))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 (DiscreteTopology ℕ) (TopologyByExample.ScatteredSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (ℕ)) : TopologyByExample.ScatteredSpace ℕ)) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T0Space ℕ :=
  propLogic4 (TopologyByExample.ScatteredSpace ℕ) (T0Space ℕ) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (ℕ)) : T0Space ℕ)) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T0Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  propLogic5 (T0Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (T0Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (T0Space ℕ) (fun _ _ ↦ («conditional_rule.product-t0.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : T0Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) (fact2 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T1Space TopologyByExample.TodorcevicStrongSSpace)) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T1Space TopologyByExample.TodorcevicStrongSSpace) → (T1Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((T1Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (T1Space TopologyByExample.TodorcevicStrongSSpace)))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 (DiscreteTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (ℕ)) : TopologicalSpace.MetrizableSpace ℕ)) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space ℕ :=
  propLogic4 (TopologicalSpace.MetrizableSpace ℕ) (T2Space ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (ℕ)) : T2Space ℕ)) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space ℕ :=
  propLogic0 (T1Space ℕ) (T2Space ℕ) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (ℕ)) : T1Space ℕ)) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  propLogic5 (T1Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (T1Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (T1Space ℕ) (fun _ _ ↦ («conditional_rule.product-t1.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : T1Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) (fact9 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic4 (T2Space TopologyByExample.TodorcevicStrongSSpace) (T2Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  propLogic5 (T2Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (T2Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (T2Space ℕ) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : T2Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) (fact14 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.SubmetrizableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.submetrizableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SubmetrizableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace)) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T25Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace) (T25Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T25Space TopologyByExample.TodorcevicStrongSSpace)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T25Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T25Space TopologyByExample.TodorcevicStrongSSpace) → (T25Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((T25Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (T25Space TopologyByExample.TodorcevicStrongSSpace)))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace ℕ :=
  propLogic4 (TopologicalSpace.MetrizableSpace ℕ) (RegularSpace ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (ℕ)) : RegularSpace ℕ)) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T25Space ℕ :=
  propLogic35 (RegularSpace ℕ) (T0Space ℕ) (T25Space ℕ) (fun _ _ ↦ («conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)) : T25Space ℕ)) (fact5 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T25Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  propLogic5 (T25Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (T25Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (T25Space ℕ) (fun _ _ ↦ («conditional_rule.product-urysohn.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : T25Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) (fact19 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic5 (RegularSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : RegularSpace TopologyByExample.TodorcevicStrongSSpace)) (fact7 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic4 (RegularSpace TopologyByExample.TodorcevicStrongSSpace) (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  propLogic5 (RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (RegularSpace ℕ) (fun _ _ ↦ («conditional_rule.product-regular.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) (fact25 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace) (ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace)) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace) → (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace ℕ :=
  propLogic4 (DiscreteTopology ℕ) (ZeroDimensionalSpace ℕ) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)) : ZeroDimensionalSpace ℕ)) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace ℕ :=
  propLogic0 (CompletelyRegularSpace ℕ) (ZeroDimensionalSpace ℕ) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)) : CompletelyRegularSpace ℕ)) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  propLogic5 (CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (CompletelyRegularSpace ℕ) (fun _ _ ↦ («conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) (fact29 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (NormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : NormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic28 _ _ _ ((«conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((NormalSpace TopologyByExample.TodorcevicStrongSSpace) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace) → (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))))) (fact35 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  have h66 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h66
  have _h65 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h66
    exact (inferInstance))
  propLogic24 _ _ _ ((«conditional_rule.product-with-discrete-second-factor-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : ((DiscreteTopology ℕ) → (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) → (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))))) (fact3 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  have h74 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h74
  have _h73 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h74
    exact (inferInstance))
  propLogic27 _ _ _ ((«conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : ((DiscreteTopology ℕ) → (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) → (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))))) (fact3 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  have h78 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h78
  have _h77 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h78
    exact (inferInstance))
  propLogic24 _ _ _ ((«conditional_rule.product-with-discrete-second-factor-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : ((DiscreteTopology ℕ) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ ((DiscreteTopology ℕ) → (PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) → (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))))) (fact3 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite ℕ) :=
  have h84 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h84
  (by
    let X := ℕ
    let h_infinite := h84
    exact (Infinite.not_finite))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Subsingleton ℕ) :=
  propLogic3 (Finite ℕ) (Subsingleton ℕ) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (ℕ)) : Finite ℕ)) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ℕ) :=
  propLogic58 (PreconnectedSpace ℕ) (DiscreteTopology ℕ) (Subsingleton ℕ) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)) : Subsingleton ℕ)) (fact3 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h87 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h89 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h89
  have _h88 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h89
    exact (inferInstance))
  propLogic9 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (PreconnectedSpace ℕ))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic3 (PreconnectedSpace ℕ) (TopologyByExample.PathPreconnectedSpace ℕ) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (ℕ)) : PreconnectedSpace ℕ)) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h94 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h96 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h96
  have _h95 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h96
    exact (inferInstance))
  propLogic9 _ _ _ ((«conditional_rule.product-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ℕ))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic36 (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T1Space TopologyByExample.TodorcevicStrongSSpace) (TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace)) (fact0 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space branchAxiom1
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic18 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace)) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic15 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : DiscreteTopology TopologyByExample.TodorcevicStrongSSpace)) (fact49 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h107 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h109 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h109
  have _h108 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h109
    exact (inferInstance))
  propLogic16 _ _ _ ((«conditional_rule.product-locally-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (LocallyConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (LocallyConnectedSpace ℕ))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic15 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : DiscreteTopology TopologyByExample.TodorcevicStrongSSpace)) (fact0 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic17 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace)) (fact7 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h118 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h120 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h120
  have _h119 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h120
    exact (inferInstance))
  propLogic16 _ _ _ ((«conditional_rule.product-locally-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (LocallyPathConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (LocallyPathConnectedSpace ℕ))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic23 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))))))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic0 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic41 (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace)) (fact61 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic18 (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact60 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h137 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h139 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h139
  have _h138 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h139
    exact (inferInstance))
  propLogic16 _ _ _ ((«conditional_rule.product-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (TotallyDisconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (TotallyDisconnectedSpace ℕ))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h144 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h146 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h146
  have _h145 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h146
    exact (inferInstance))
  propLogic16 _ _ _ ((«conditional_rule.product-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (TotallySeparatedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (TotallySeparatedSpace ℕ))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace)))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic18 (IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact60 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h155 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h157 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h157
  have _h156 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h157
    exact (inferInstance))
  propLogic16 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (ZeroDimensionalSpace ℕ))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology ℕ :=
  propLogic0 (FirstCountableTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (ℕ)) : FirstCountableTopology ℕ)) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  propLogic5 (FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (FirstCountableTopology ℕ) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) (fact76 branchAxiom1) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have h167 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h167
  have _h166 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h167
    exact (inferInstance))
  propLogic47 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : ((SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) → (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Countable ℕ :=
  have h174 : Countable ℕ := inferInstance
  let : Countable ℕ := h174
  (by
    let X := ℕ
    let h_countable := h174
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 (Countable ℕ) (TopologicalSpace.SeparableSpace ℕ) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (ℕ)) : TopologicalSpace.SeparableSpace ℕ)) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)) :=
  propLogic5 (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TopologicalSpace.SeparableSpace ℕ) (fun _ _ ↦ («conditional_rule.product-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) (fact80 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (LindelofSpace TopologyByExample.TodorcevicStrongSSpace))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have h181 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h181
  have _h180 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h181
    exact (inferInstance))
  propLogic47 _ _ ((«conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : ((LindelofSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) → (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h184 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h186 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h186
  have _h185 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h186
    exact (inferInstance))
  propLogic16 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (TopologicalSpace.MetrizableSpace ℕ))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace ℕ) :=
  propLogic58 (CompactSpace ℕ) (DiscreteTopology ℕ) (Finite ℕ) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (ℕ)) : Finite ℕ)) (fact3 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h191 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h193 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h193
  have _h192 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h193
    exact (inferInstance))
  propLogic9 _ _ _ ((«conditional_rule.product-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (CompactSpace ℕ))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace))) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h200 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h202 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h202
  have _h201 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h202
    exact (inferInstance))
  propLogic16 _ _ _ ((«conditional_rule.product-sigma-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (SigmaCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (SigmaCompactSpace ℕ))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_pseudocompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic18 (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have h210 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h210
  have _h209 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h210
    exact (inferInstance))
  propLogic47 _ _ ((«conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : ((CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) → (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))))) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  propLogic3 (CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) : CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic37 (CompactSpace TopologyByExample.TodorcevicStrongSSpace) (Countable TopologyByExample.TodorcevicStrongSSpace) (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : Countable TopologyByExample.TodorcevicStrongSSpace)) (fact7 branchAxiom1) (fact0 branchAxiom1) (fact75 branchAxiom1) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic39 _ _ ((«conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompactSpace TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (CompactSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) :=
  have _h219 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) := inferInstance
  have h221 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h221
  have _h220 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h221
    exact (inferInstance))
  propLogic16 _ _ _ ((«conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (Y := (ℕ)) : (WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (WeaklyLocallyCompactSpace ℕ))) (fact99 branchAxiom1)
end conditionalProof22
open conditionalProof22 in
theorem conditionalWitness22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (T0Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (T1Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (T2Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (T25Space ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (¬(PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ))) ∧ (¬(LindelofSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) ∧ (¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) × (ℕ)))) :=
  ⟨(fact6 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact22 branchAxiom1), (fact26 branchAxiom1), (fact32 branchAxiom1), (fact38 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact54 branchAxiom1), (fact58 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact74 branchAxiom1), (fact78 branchAxiom1), (fact79 branchAxiom1), (fact83 branchAxiom1), (fact85 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1), (fact91 branchAxiom1), (fact95 branchAxiom1), (fact96 branchAxiom1), (fact100 branchAxiom1)⟩

namespace conditionalProof23
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-t0» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (T0Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (T0Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact2 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (T1Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (T1Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact1 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (T2Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact0 branchAxiom1) (fact0 branchAxiom1)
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
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-urysohn» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (T25Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (T25Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact9 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (RegularSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (RegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact8 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic25 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.RealcompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-completely-regular» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (CompletelyRegularSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact13 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic25 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (T2Space (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (NormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (NormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact15 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (CompletelyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact18 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (PerfectlyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact17 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  have _h38 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  have _h39 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  propLogic11 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((PreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → False)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  have _h42 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  have _h43 : Nonempty (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
  propLogic11 _ ((«conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) → False)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (LocallyConnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact23 branchAxiom1) (fact23 branchAxiom1)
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
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic66 _ _ ((«conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (LocallyPathConnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (LocallyPathConnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : DiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact33 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic66 _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (TotallyDisconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TotallyDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic66 _ _ ((«conditional_rule.sum-totally-separated» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (TotallySeparatedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (TotallySeparatedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TotallySeparatedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : IndiscreteTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact33 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic66 _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (ZeroDimensionalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (ZeroDimensionalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic25 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact26 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (FirstCountableTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (FirstCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact41 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic66 _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (SecondCountableTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (SecondCountableTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic66 _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-lindelof» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (LindelofSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (LindelofSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact46 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  propLogic66 _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (CompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact6 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (SigmaCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (SigmaCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact45 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (CountablyCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact26 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder := by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable branchAxiom1
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := by
  first
  | infer_instance
  |
    have h99 : (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) → (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) → (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinProductCone.Interval branchAxiom1
      intro h1 h2
      let : CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1))
    have h98 : SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1) := propLogic35 (CountablyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval branchAxiom1), @OrderTopology (TopologyByExample.SuslinProductCone.Interval branchAxiom1) _ o.toPreorder) (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) h99 (fact53 branchAxiom1) (fact26 branchAxiom1)
    exact h98
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (SeqCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (SeqCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact54 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) :=
  propLogic65 _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) (Y := (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) : (WeaklyLocallyCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) (fact7 branchAxiom1) (fact7 branchAxiom1)
end conditionalProof23
open conditionalProof23 in
theorem conditionalWitness23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (T1Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (T2Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (T25Space ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (RegularSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (CompletelyRegularSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (NormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (CompletelyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (PerfectlyNormalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (LocallyConnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (FirstCountableTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (LindelofSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1)))) ∧ (CompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (SigmaCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (CountablyCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (SeqCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) ∧ (WeaklyLocallyCompactSpace ((TopologyByExample.SuslinProductCone.Interval branchAxiom1) ⊕ (TopologyByExample.SuslinProductCone.Interval branchAxiom1))) :=
  ⟨(fact3 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact11 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact19 branchAxiom1), (fact20 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact24 branchAxiom1), (fact32 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact43 branchAxiom1), (fact44 branchAxiom1), (fact47 branchAxiom1), (fact49 branchAxiom1), (fact50 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact56 branchAxiom1)⟩

namespace conditionalProof31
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
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T0Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (T0Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T0Space (WithTopology Bool ⊤)))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)) : T0Space (WithTopology Bool ⊤))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (T1Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T1Space (WithTopology Bool ⊤)))) (fact4 branchAxiom1)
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
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T2Space (WithTopology Bool ⊤)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (T25Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (T25Space (WithTopology Bool ⊤)))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact15 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)) : ZeroDimensionalSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyRegularSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)) : CompletelyRegularSpace (WithTopology Bool ⊤))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompletelyRegularSpace (WithTopology Bool ⊤)) (RegularSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)) : RegularSpace (WithTopology Bool ⊤))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (RegularSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (RegularSpace (WithTopology Bool ⊤)))) (fact18 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (CompletelyRegularSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompletelyRegularSpace (WithTopology Bool ⊤)))) (fact17 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 (NormalSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)) : NormalSpace (WithTopology Bool ⊤))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (NormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (NormalSpace (WithTopology Bool ⊤)))) (fact15 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)) : PerfectlyNormalSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyNormalSpace (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)) : CompletelyNormalSpace (WithTopology Bool ⊤))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompletelyNormalSpace (WithTopology Bool ⊤)))) (fact14 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (PerfectlyNormalSpace (WithTopology Bool ⊤)))) (fact13 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  have _h59 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  have h61 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h61
  have _h60 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h61
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : ((PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  have _h64 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  have h66 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h66
  have _h65 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h66
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (LocallyConnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (LocallyConnectedSpace (WithTopology Bool ⊤)))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic3 (LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (LocallyPathConnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (LocallyPathConnectedSpace (WithTopology Bool ⊤)))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)) : PreconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic64 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic30 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)) : DiscreteTopology (WithTopology Bool ⊤))) (fact37 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (TotallyDisconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TotallyDisconnectedSpace (WithTopology Bool ⊤)))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (TotallySeparatedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-separated» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (TotallySeparatedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TotallySeparatedSpace (WithTopology Bool ⊤)))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic18 (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : IndiscreteTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact43 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (ZeroDimensionalSpace (WithTopology Bool ⊤)))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic25 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact50 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 (FirstCountableTopology (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)) : FirstCountableTopology (WithTopology Bool ⊤))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (FirstCountableTopology (WithTopology Bool ⊤)))) (fact51 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (SecondCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (SecondCountableTopology (WithTopology Bool ⊤)))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (WithTopology Bool ⊤) :=
  propLogic0 (LindelofSpace (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-lindelof» (X := (WithTopology Bool ⊤)) : LindelofSpace (WithTopology Bool ⊤))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (LindelofSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (LindelofSpace (WithTopology Bool ⊤)))) (fact58 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CompactSpace (WithTopology Bool ⊤)))) (fact49 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompactSpace (WithTopology Bool ⊤)) (SigmaCompactSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)) : SigmaCompactSpace (WithTopology Bool ⊤))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (SigmaCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (SigmaCompactSpace (WithTopology Bool ⊤)))) (fact57 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompactSpace (WithTopology Bool ⊤)) (CountablyCompactSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)) : CountablyCompactSpace (WithTopology Bool ⊤))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (CountablyCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (CountablyCompactSpace (WithTopology Bool ⊤)))) (fact50 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic35 (CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact70 branchAxiom1) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic36 (CompactSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (SeqCompactSpace (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)) : SeqCompactSpace (WithTopology Bool ⊤))) (fact63 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (SeqCompactSpace (WithTopology Bool ⊤)))) (fact71 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 (CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompactSpace (WithTopology Bool ⊤)) (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)) : WeaklyLocallyCompactSpace (WithTopology Bool ⊤))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (WithTopology Bool ⊤)) : (WeaklyLocallyCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) ∧ (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)))) (fact74 branchAxiom1) (fact75 branchAxiom1)
end conditionalProof31
open conditionalProof31 in
theorem conditionalWitness31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (¬(T0Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T1Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T25Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (RegularSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (NormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (CompletelyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (LindelofSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤)))) ∧ (CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (SigmaCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (CountablyCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) ∧ (WeaklyLocallyCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) ⊕ (WithTopology Bool ⊤))) :=
  ⟨(fact3 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact26 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1), (fact36 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact48 branchAxiom1), (fact54 branchAxiom1), (fact55 branchAxiom1), (fact56 branchAxiom1), (fact60 branchAxiom1), (fact62 branchAxiom1), (fact64 branchAxiom1), (fact66 branchAxiom1), (fact68 branchAxiom1), (fact73 branchAxiom1), (fact76 branchAxiom1)⟩

namespace conditionalProof34
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T0Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T0Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T0Space TopologyByExample.TodorcevicStrongSSpace)) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (unitInterval)) : T2Space unitInterval)) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space unitInterval :=
  propLogic0 (T1Space unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (unitInterval)) : T1Space unitInterval)) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T0Space unitInterval :=
  propLogic0 (T0Space unitInterval) (T1Space unitInterval) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (unitInterval)) : T0Space unitInterval)) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T0Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t0» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (T0Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (T0Space TopologyByExample.TodorcevicStrongSSpace) ∧ (T0Space unitInterval))) (fact1 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T1Space TopologyByExample.TodorcevicStrongSSpace)) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (T1Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (T1Space TopologyByExample.TodorcevicStrongSSpace) ∧ (T1Space unitInterval))) (fact8 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (T2Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (T2Space TopologyByExample.TodorcevicStrongSSpace) ∧ (T2Space unitInterval))) (fact7 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.SubmetrizableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.submetrizableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SubmetrizableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace)) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T25Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace) (T25Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T25Space TopologyByExample.TodorcevicStrongSSpace)) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SubmetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)) : TopologyByExample.SubmetrizableSpace unitInterval)) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace unitInterval) (TopologyByExample.SubmetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)) : TopologyByExample.FunctionallyHausdorffSpace unitInterval)) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T25Space unitInterval :=
  propLogic4 (TopologyByExample.FunctionallyHausdorffSpace unitInterval) (T25Space unitInterval) (fun _ ↦ («conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)) : T25Space unitInterval)) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T25Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (T25Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (T25Space TopologyByExample.TodorcevicStrongSSpace) ∧ (T25Space unitInterval))) (fact13 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic5 (RegularSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : RegularSpace TopologyByExample.TodorcevicStrongSSpace)) (fact7 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (RegularSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (unitInterval)) : RegularSpace unitInterval)) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (RegularSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (RegularSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (RegularSpace unitInterval))) (fact19 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace) (ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace)) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)) : WeaklyLocallyCompactSpace unitInterval)) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace unitInterval :=
  propLogic5 (CompletelyRegularSpace unitInterval) (RegularSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)) : CompletelyRegularSpace unitInterval)) (fact20 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (CompletelyRegularSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (CompletelyRegularSpace unitInterval))) (fact23 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (NormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : NormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h50 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h49 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h50 (fact31 branchAxiom1)
    exact h49
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace unitInterval :=
  propLogic4 (CompletelyNormalSpace unitInterval) (NormalSpace unitInterval) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (unitInterval)) : NormalSpace unitInterval)) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (NormalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (NormalSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (NormalSpace unitInterval))) (fact30 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (CompletelyNormalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (CompletelyNormalSpace unitInterval))) (fact29 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (PerfectlyNormalSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)) : PerfectlyNormalSpace unitInterval)) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (PerfectlyNormalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (PerfectlyNormalSpace unitInterval))) (fact28 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  have _h60 : Nonempty TopologyByExample.TodorcevicStrongSSpace := inferInstance
  have _h61 : Nonempty unitInterval := inferInstance
  propLogic11 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : ((PreconnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) → False)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  have _h64 : Nonempty TopologyByExample.TodorcevicStrongSSpace := inferInstance
  have _h65 : Nonempty unitInterval := inferInstance
  propLogic11 _ ((«conditional_rule.sum-not-path-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) → False)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic36 (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T1Space TopologyByExample.TodorcevicStrongSSpace) (TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace)) (fact0 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space branchAxiom1
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic18 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace)) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic15 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : DiscreteTopology TopologyByExample.TodorcevicStrongSSpace)) (fact40 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (LocallyConnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (LocallyConnectedSpace unitInterval))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic15 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : DiscreteTopology TopologyByExample.TodorcevicStrongSSpace)) (fact0 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic17 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace)) (fact7 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (LocallyPathConnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (LocallyPathConnectedSpace unitInterval))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : LocallyPathConnectedSpace unitInterval :=
  propLogic4 (TopologyByExample.LocallyArcConnectedSpace unitInterval) (LocallyPathConnectedSpace unitInterval) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)) : LocallyPathConnectedSpace unitInterval)) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology unitInterval) :=
  propLogic34 (CompactSpace unitInterval) (DiscreteTopology unitInterval) (Finite unitInterval) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (unitInterval)) : Finite unitInterval)) (fact24 branchAxiom1) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic53 (DiscreteTopology unitInterval) (LocallyPathConnectedSpace unitInterval) (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)) : DiscreteTopology unitInterval)) (fact49 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic18 (TotallyDisconnectedSpace unitInterval) (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (unitInterval)) : TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (TotallyDisconnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (TotallyDisconnectedSpace unitInterval))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 (TotallyDisconnectedSpace unitInterval) (TotallySeparatedSpace unitInterval) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)) : TotallyDisconnectedSpace unitInterval)) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-separated» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (TotallySeparatedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (TotallySeparatedSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (TotallySeparatedSpace unitInterval))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 (TopologyByExample.ArcConnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)) : TopologyByExample.PathPreconnectedSpace unitInterval)) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PreconnectedSpace unitInterval :=
  propLogic0 (PreconnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (unitInterval)) : PreconnectedSpace unitInterval)) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Subsingleton unitInterval) :=
  propLogic3 (Finite unitInterval) (Subsingleton unitInterval) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (unitInterval)) : Finite unitInterval)) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreirreducibleSpace unitInterval) :=
  propLogic41 (PreirreducibleSpace unitInterval) (Subsingleton unitInterval) (T2Space unitInterval) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (unitInterval)) : Subsingleton unitInterval)) (fact3 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(IndiscreteTopology unitInterval) :=
  propLogic3 (PreirreducibleSpace unitInterval) (IndiscreteTopology unitInterval) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (unitInterval)) : PreirreducibleSpace unitInterval)) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic30 (PreconnectedSpace unitInterval) (IndiscreteTopology unitInterval) (ZeroDimensionalSpace unitInterval) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (unitInterval)) : IndiscreteTopology unitInterval)) (fact59 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (ZeroDimensionalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (ZeroDimensionalSpace unitInterval))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology unitInterval :=
  propLogic0 (FirstCountableTopology unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)) : FirstCountableTopology unitInterval)) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (FirstCountableTopology ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) ∧ (FirstCountableTopology unitInterval))) (fact65 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (SecondCountableTopology ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) ∧ (SecondCountableTopology unitInterval))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CountablyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (unitInterval)) : CountablyCompactSpace unitInterval)) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)) : TopologyByExample.SigmaLocallyFiniteBase unitInterval)) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : SecondCountableTopology unitInterval :=
  propLogic25 (CountablyCompactSpace unitInterval) (SecondCountableTopology unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)) : SecondCountableTopology unitInterval)) (fact72 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4 (SecondCountableTopology unitInterval) (TopologicalSpace.SeparableSpace unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (unitInterval)) : TopologicalSpace.SeparableSpace unitInterval)) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (TopologicalSpace.SeparableSpace unitInterval))) (fact71 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (LindelofSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (LindelofSpace unitInterval))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic41 (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace)) (fact71 branchAxiom1) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (TopologicalSpace.MetrizableSpace unitInterval))) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic37 (CompactSpace TopologyByExample.TodorcevicStrongSSpace) (Countable TopologyByExample.TodorcevicStrongSSpace) (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : Countable TopologyByExample.TodorcevicStrongSSpace)) (fact7 branchAxiom1) (fact0 branchAxiom1) (fact65 branchAxiom1) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (CompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (CompactSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (CompactSpace unitInterval))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sigma-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (SigmaCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (SigmaCompactSpace unitInterval))) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_pseudocompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic18 (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (CountablyCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (CountablyCompactSpace unitInterval))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (SeqCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (SeqCompactSpace unitInterval))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) (Y := (unitInterval)) : (WeaklyLocallyCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ↔ (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) ∧ (WeaklyLocallyCompactSpace unitInterval))) (fact18 branchAxiom1) (fact25 branchAxiom1)
end conditionalProof34
open conditionalProof34 in
theorem conditionalWitness34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (T0Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (T1Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (T2Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (T25Space ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (RegularSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (CompletelyRegularSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (NormalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (CompletelyNormalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (PerfectlyNormalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (¬(PreconnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (FirstCountableTopology ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) ∧ (¬(LindelofSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval)))) ∧ (WeaklyLocallyCompactSpace ((TopologyByExample.TodorcevicStrongSSpace) ⊕ (unitInterval))) :=
  ⟨(fact6 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact17 branchAxiom1), (fact21 branchAxiom1), (fact27 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact44 branchAxiom1), (fact47 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact64 branchAxiom1), (fact67 branchAxiom1), (fact70 branchAxiom1), (fact76 branchAxiom1), (fact77 branchAxiom1), (fact79 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact87 branchAxiom1), (fact89 branchAxiom1), (fact90 branchAxiom1)⟩

namespace conditionalProof38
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
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T0Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t0» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (T0Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (T0Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (T0Space (WithTopology Bool ⊤)))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)) : T0Space (WithTopology Bool ⊤))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (T1Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (T1Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (T1Space (WithTopology Bool ⊤)))) (fact4 branchAxiom1)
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
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T2Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (T2Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (T2Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (T2Space (WithTopology Bool ⊤)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (T25Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (T25Space (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (T25Space (WithTopology Bool ⊤)))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder := by exact ⟨inferInstance, inferInstance⟩
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h28 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h27 : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic4 (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) h28 (fact13 branchAxiom1)
    exact h27
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact14 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic4 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)) : ZeroDimensionalSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyRegularSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)) : CompletelyRegularSpace (WithTopology Bool ⊤))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompletelyRegularSpace (WithTopology Bool ⊤)) (RegularSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)) : RegularSpace (WithTopology Bool ⊤))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-regular» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (RegularSpace (WithTopology Bool ⊤)))) (fact17 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact16 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-regular» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (CompletelyRegularSpace (WithTopology Bool ⊤)))) (fact23 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic4 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic28 _ _ _ ((«conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))))) (fact27 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 (NormalSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)) : NormalSpace (WithTopology Bool ⊤))) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (NormalSpace (WithTopology Bool ⊤)))) (fact29 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)) : PerfectlyNormalSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyNormalSpace (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)) : CompletelyNormalSpace (WithTopology Bool ⊤))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (CompletelyNormalSpace (WithTopology Bool ⊤)))) (fact34 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (PerfectlyNormalSpace (WithTopology Bool ⊤)))) (fact33 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  have _h71 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) := inferInstance
  have h73 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h73
  have _h72 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h73
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : ((PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  have _h76 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) := inferInstance
  have h78 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h78
  have _h77 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h78
    exact (inferInstance))
  propLogic11 _ ((«conditional_rule.sum-not-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : ((TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) → False)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h83 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1 h2
      let : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h82 : LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic35 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) h83 (fact13 branchAxiom1) (fact41 branchAxiom1)
    exact h82
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic4 (LocallyConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ ↦ («conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 (IndiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)) : LocallyPathConnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (LocallyConnectedSpace (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)) : LocallyConnectedSpace (WithTopology Bool ⊤))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-locally-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (LocallyConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (LocallyConnectedSpace (WithTopology Bool ⊤)))) (fact43 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Finite (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic19 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact47 branchAxiom1) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic55 (PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact41 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (LocallyPathConnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (LocallyPathConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (LocallyPathConnectedSpace (WithTopology Bool ⊤)))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)) : PreconnectedSpace (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic64 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)) : Subsingleton (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic30 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)) : DiscreteTopology (WithTopology Bool ⊤))) (fact55 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (TotallyDisconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (TotallyDisconnectedSpace (WithTopology Bool ⊤)))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic3 (T2Space (WithTopology Bool ⊤)) (TotallySeparatedSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (TotallySeparatedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (TotallySeparatedSpace (WithTopology Bool ⊤)))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic30 (LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact43 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (ZeroDimensionalSpace (WithTopology Bool ⊤)))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic56 (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact15 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 (FirstCountableTopology (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)) : FirstCountableTopology (WithTopology Bool ⊤))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (FirstCountableTopology (WithTopology Bool ⊤)))) (fact64 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic18 (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (SecondCountableTopology (WithTopology Bool ⊤)))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (WithTopology Bool ⊤) :=
  propLogic0 (LindelofSpace (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.second-countable-implies-lindelof» (X := (WithTopology Bool ⊤)) : LindelofSpace (WithTopology Bool ⊤))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-lindelof» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (LindelofSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (LindelofSpace (WithTopology Bool ⊤)))) (fact76 branchAxiom1) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic18 (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)) : T2Space (WithTopology Bool ⊤))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic9 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (CompactSpace (WithTopology Bool ⊤)))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 (CompactSpace (WithTopology Bool ⊤)) (SigmaCompactSpace (WithTopology Bool ⊤)) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)) : SigmaCompactSpace (WithTopology Bool ⊤))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sigma-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (SigmaCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (SigmaCompactSpace (WithTopology Bool ⊤)))) (fact83 branchAxiom1) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic17 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact75 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-countably-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (CountablyCompactSpace (WithTopology Bool ⊤)))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 (CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ↔ (SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (SeqCompactSpace (WithTopology Bool ⊤)))) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) :=
  propLogic39 _ _ ((«conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) : ((CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) → (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1))))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) :=
  propLogic16 _ _ _ ((«conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) (Y := (WithTopology Bool ⊤)) : (WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1))) ∧ (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)))) (fact93 branchAxiom1)
end conditionalProof38
open conditionalProof38 in
theorem conditionalWitness38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (¬(T0Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T1Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T2Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(T25Space ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (RegularSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ∧ (NormalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ∧ (CompletelyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ∧ (PerfectlyNormalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(PreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (LocallyConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (FirstCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (LindelofSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(CompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (SigmaCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) ∧ (¬(WeaklyLocallyCompactSpace ((TopologyByExample.UniformCone (TopologyByExample.SuslinLine.Space branchAxiom1)) ⊕ (WithTopology Bool ⊤)))) :=
  ⟨(fact3 branchAxiom1), (fact5 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact21 branchAxiom1), (fact24 branchAxiom1), (fact32 branchAxiom1), (fact37 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact46 branchAxiom1), (fact54 branchAxiom1), (fact58 branchAxiom1), (fact60 branchAxiom1), (fact62 branchAxiom1), (fact67 branchAxiom1), (fact71 branchAxiom1), (fact73 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact82 branchAxiom1), (fact86 branchAxiom1), (fact89 branchAxiom1), (fact92 branchAxiom1), (fact94 branchAxiom1)⟩

namespace conditionalProof49
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T0Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T0Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.scattered-implies-t0» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T0Space TopologyByExample.TodorcevicStrongSSpace)) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T0Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-t0» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T0Space TopologyByExample.TodorcevicStrongSSpace) → (T0Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((T0Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (T0Space TopologyByExample.TodorcevicStrongSSpace)))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (T1Space TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T1Space TopologyByExample.TodorcevicStrongSSpace)) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T1Space TopologyByExample.TodorcevicStrongSSpace) → (T1Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((T1Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (T1Space TopologyByExample.TodorcevicStrongSSpace)))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic4 (T2Space TopologyByExample.TodorcevicStrongSSpace) (T2Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T2Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.SubmetrizableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.submetrizableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.SubmetrizableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace)) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T25Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TodorcevicStrongSSpace) (T25Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace)) : T25Space TopologyByExample.TodorcevicStrongSSpace)) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T25Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((T25Space TopologyByExample.TodorcevicStrongSSpace) → (T25Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((T25Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (T25Space TopologyByExample.TodorcevicStrongSSpace)))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic5 (RegularSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : RegularSpace TopologyByExample.TodorcevicStrongSSpace)) (fact3 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic4 (RegularSpace TopologyByExample.TodorcevicStrongSSpace) (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace) (ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace)) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic26 _ _ ((«conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace) → (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 (CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (NormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : NormalSpace TopologyByExample.TodorcevicStrongSSpace)) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 (TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace) (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic28 _ _ _ ((«conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((NormalSpace TopologyByExample.TodorcevicStrongSSpace) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.TodorcevicStrongSSpace) → (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))))) (fact19 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic23 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))))))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic0 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic36 (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T1Space TopologyByExample.TodorcevicStrongSSpace) (TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace)) (fact0 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space branchAxiom1
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic18 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace)) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic15 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (TotallyDisconnectedSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : DiscreteTopology TopologyByExample.TodorcevicStrongSSpace)) (fact26 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic15 (DiscreteTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.TodorcevicStrongSSpace)) : DiscreteTopology TopologyByExample.TodorcevicStrongSSpace)) (fact0 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic17 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TodorcevicStrongSSpace)) (fact3 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic41 (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicStrongSSpace) (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace)) (fact34 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic18 (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact25 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic3 (TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace)))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic18 (IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic30 (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) : IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) (fact25 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic29 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (LindelofSpace TopologyByExample.TodorcevicStrongSSpace))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic37 (CompactSpace TopologyByExample.TodorcevicStrongSSpace) (Countable TopologyByExample.TodorcevicStrongSSpace) (FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace) (T2Space TopologyByExample.TodorcevicStrongSSpace) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)) : Countable TopologyByExample.TodorcevicStrongSSpace)) (fact3 branchAxiom1) (fact0 branchAxiom1) (fact45 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic31 _ _ ((«conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (CompactSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (LindelofSpace TopologyByExample.TodorcevicStrongSSpace) (SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)) : LindelofSpace TopologyByExample.TodorcevicStrongSSpace)) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace))) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_pseudocompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic18 (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 (CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) (SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace)) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ↔ (SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic39 _ _ ((«conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)) : ((CompactSpace TopologyByExample.TodorcevicStrongSSpace) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) → (CompactSpace TopologyByExample.TodorcevicStrongSSpace)))) (fact50 branchAxiom1)
end conditionalProof49
open conditionalProof49 in
theorem conditionalWitness49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (T0Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (T1Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (T2Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (T25Space (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace))) ∧ (¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicStrongSSpace)))) :=
  ⟨(fact2 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact10 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact21 branchAxiom1), (fact23 branchAxiom1), (fact22 branchAxiom1), (fact25 branchAxiom1), (fact24 branchAxiom1), (fact30 branchAxiom1), (fact33 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact44 branchAxiom1), (fact46 branchAxiom1), (fact42 branchAxiom1), (fact47 branchAxiom1), (fact48 branchAxiom1), (fact38 branchAxiom1), (fact51 branchAxiom1), (fact53 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact59 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalOtherProperties02
