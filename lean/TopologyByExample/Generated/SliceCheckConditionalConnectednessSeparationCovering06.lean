/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore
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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CHScatteredQuotients
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiamondScatteredInterval
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosProperties
public import TopologyByExample.Spaces.ErdosSigmaCompact
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.KnasterNyikosBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SuslinLine
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Spaces.TychonoffPlank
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
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableOrdinalSpaces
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
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MysiorMetacompact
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
# Conditional witness shard 06 for `connectedness-separation-covering`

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

namespace TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering06
open TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCoveringCore

namespace conditionalProof3
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Single branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T0Space (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (T0Space (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHScattered.Single branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.CHScattered.Single branchAxiom1)) (T2Space (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TotallySeparatedSpace (TopologyByExample.CHScattered.Single branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T25Space (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic0 (TotallySeparatedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (T25Space (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic1 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.CHScattered.Single branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic1 (CompletelyNormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : NormalSpace (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (NormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : R0Space (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic0 (PerfectlyNormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (R0Space (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (NormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (R0Space (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact9 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (RegularSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TotallyDisconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic1 (TotallyDisconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) := TopologyByExample.CHScattered.Single.not_zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic6 (DiscreteTopology (TopologyByExample.CHScattered.Single branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PreconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic7 (PreconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (DiscreteTopology (TopologyByExample.CHScattered.Single branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact13 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic8 (PreconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Subsingleton (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic8 (DiscreteTopology (TopologyByExample.CHScattered.Single branchAxiom1)) (Subsingleton (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic5 (TopologyByExample.ArcConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (Subsingleton (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact0 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic9 (DiscreteTopology (TopologyByExample.CHScattered.Single branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact13 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic8 (LocallyConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic9 (DiscreteTopology (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact0 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic6 (TopologyByExample.BiconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (PreconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic8 (PreconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic0 (TotallyDisconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic11 (TopologicalSpace.MetrizableSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact0 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic1 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1) :=
  propLogic1 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic13 (ParacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (T2Space (TopologyByExample.CHScattered.Single branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact2 branchAxiom1) (fact0 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.CHScattered.Single branchAxiom1)) :=
  propLogic6 (CompactSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (ParacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.CHScattered.Single branchAxiom1))) (fact31 branchAxiom1)
end conditionalProof3
open conditionalProof3 in
theorem conditionalWitness3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (T0Space (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (T1Space (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (T2Space (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (T25Space (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (RegularSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (NormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (PerfectlyNormalSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (¬(PreconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (TotallyDisconnectedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (TotallySeparatedSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (¬(DiscreteTopology (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1)) ∧ (¬(CompactSpace (TopologyByExample.CHScattered.Single branchAxiom1))) ∧ (¬(ParacompactSpace (TopologyByExample.CHScattered.Single branchAxiom1))) :=
  ⟨(fact1 branchAxiom1), (fact3 branchAxiom1), (fact2 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact12 branchAxiom1), (fact11 branchAxiom1), (fact9 branchAxiom1), (fact8 branchAxiom1), (fact7 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact19 branchAxiom1), (fact20 branchAxiom1), (fact21 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact13 branchAxiom1), (fact4 branchAxiom1), (fact14 branchAxiom1), (fact0 branchAxiom1), (fact15 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact31 branchAxiom1)⟩

namespace conditionalProof14
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (T2Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic1 (T0Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (T1Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (NormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic1 (R0Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (T1Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (NormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (R0Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (T0Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact6 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (T25Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (RegularSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) := by exact TopologyByExample.KnasterNyikosBouquet.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasDispersionPoint (TopologyByExample.KnasterNyikosBouquet branchAxiom1) := by exact TopologyByExample.KnasterNyikosBouquet.hasDispersionPoint branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic1 (TopologyByExample.BiconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic0 (TopologyByExample.BiconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (PreconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic6 (IndiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic10 (CompletelyRegularSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (IndiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact6 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic40 (TopologyByExample.BiconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact14 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic6 (DiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic8 (DiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (Subsingleton (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic11 (TopologyByExample.ArcConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.BiconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (Subsingleton (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact14 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic105 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (NormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (T0Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-countably-metacompact» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact2 branchAxiom1) (fact4 branchAxiom1) (fact13 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic8 (LocallyConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic21 (TopologyByExample.BiconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (DiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact14 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1) :=
  propLogic39 (TopologyByExample.BiconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (T1Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact1 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic21 (PreconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (DiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact15 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic8 (TotallyDisconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic21 (PreconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (IndiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact15 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic5 (TopologyByExample.ScatteredSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (T1Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact1 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (TopologyByExample.MetacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic9 (TopologyByExample.MetacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (SigmaCompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (T2Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact0 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic6 (CompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (SigmaCompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (ParacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) (fact11 branchAxiom1)
end conditionalProof14
open conditionalProof14 in
theorem conditionalWitness14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (T1Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (T2Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (T25Space (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (RegularSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (NormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (CompletelyNormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (TopologyByExample.BiconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (TopologyByExample.HasDispersionPoint (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1)) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(DiscreteTopology (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(CompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) ∧ (¬(ParacompactSpace (TopologyByExample.KnasterNyikosBouquet branchAxiom1))) :=
  ⟨(fact2 branchAxiom1), (fact1 branchAxiom1), (fact0 branchAxiom1), (fact8 branchAxiom1), (fact7 branchAxiom1), (fact9 branchAxiom1), (fact6 branchAxiom1), (fact4 branchAxiom1), (fact3 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact18 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact14 branchAxiom1), (fact13 branchAxiom1), (fact17 branchAxiom1), (fact26 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact20 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact10 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1)⟩

namespace conditionalProof25
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) := TopologyByExample.CHBouquet.BaloghCube.biconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) := TopologyByExample.CHBouquet.BaloghCube.not_completelyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T0Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) :=
  propLogic86 (TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (CompletelyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (T0Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-completely-normal» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (h2 := h2)) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) := TopologyByExample.CHBouquet.BaloghCube.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (T2Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : NormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) := TopologyByExample.CHBouquet.BaloghCube.normalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : R0Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) :=
  propLogic1 (R0Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (T1Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (NormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (R0Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact5 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (T0Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact7 branchAxiom1) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T25Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (T25Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (RegularSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic8 (CompletelyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) :=
  propLogic0 (TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (PreconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) :=
  propLogic4 (TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (T2Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact0 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) := TopologyByExample.CHBouquet.BaloghCube.not_hasDispersionPoint branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Subsingleton (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  have _h23 : Nonempty (TopologyByExample.CHBouquet.BaloghCube branchAxiom1) := TopologyByExample.CHBouquet.BaloghCube.nonempty branchAxiom1
  propLogic8 (TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (Subsingleton (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic44 (TopologyByExample.PathPreconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (Subsingleton (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact13 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic11 (TopologyByExample.ArcConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (Subsingleton (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact0 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic45 (TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (Subsingleton (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (T2Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact0 branchAxiom1) (fact3 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic8 (LocallyConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic27 (PreconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (DiscreteTopology (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (Subsingleton (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact12 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic21 (TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (DiscreteTopology (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact0 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic88 (TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (CompletelyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ h3 ↦ «conditional_rule.ultraconnected-biconnected-not-dispersion-implies-completely-normal» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (h3 := h3)) (fact0 branchAxiom1) (fact14 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic40 (NormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact5 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic21 (PreconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (Subsingleton (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact12 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic8 (TotallyDisconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(IndiscreteTopology (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic6 (IndiscreteTopology (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic21 (PreconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (IndiscreteTopology (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact12 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic5 (TopologyByExample.ScatteredSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (T1Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact4 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) := TopologyByExample.CHBouquet.BaloghCube.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic46 (TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (CompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (Subsingleton (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (T2Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact3 branchAxiom1) (fact0 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (ParacompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) (fact33 branchAxiom1)
end conditionalProof25
open conditionalProof25 in
theorem conditionalWitness25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (T0Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (T1Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (T2Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (T25Space (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (RegularSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (CompletelyRegularSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (NormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (¬(CompletelyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1)) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(DiscreteTopology (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(CompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) ∧ (¬(ParacompactSpace (TopologyByExample.CHBouquet.BaloghCube branchAxiom1))) :=
  ⟨(fact2 branchAxiom1), (fact4 branchAxiom1), (fact3 branchAxiom1), (fact9 branchAxiom1), (fact8 branchAxiom1), (fact10 branchAxiom1), (fact7 branchAxiom1), (fact5 branchAxiom1), (fact1 branchAxiom1), (fact11 branchAxiom1), (fact12 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact21 branchAxiom1), (fact0 branchAxiom1), (fact14 branchAxiom1), (fact23 branchAxiom1), (fact13 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact20 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1)⟩

namespace conditionalProof33
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) := TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (T2Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T0Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) :=
  propLogic1 (T0Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (T1Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) := TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.regularSpace branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T25Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) :=
  propLogic39 (RegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (T0Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (T25Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact2 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) := TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_functionallyHausdorffSpace branchAxiom1
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic7 (CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (T0Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact2 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : R0Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) :=
  propLogic1 (R0Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (RegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(NormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic9 (CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (NormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (R0Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact7 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic6 (CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (NormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic8 (CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) := TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.biconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) :=
  propLogic0 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) := TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_stronglyConnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic40 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact11 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic6 (TopologyByExample.ArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic40 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-locally-connected-implies-strongly-connected» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact11 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic8 (LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic6 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) := TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_hasDispersionPoint branchAxiom1
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) :=
  propLogic4 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (T2Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact11 branchAxiom1) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Subsingleton (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  have _h33 : Nonempty (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) := TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.nonempty branchAxiom1
  propLogic8 (TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (Subsingleton (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic21 (PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (Subsingleton (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact12 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic8 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic10 (T0Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact2 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic40 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact11 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic6 (DiscreteTopology (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic8 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologyByExample.SubmetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1) := TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic46 (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (CompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (Subsingleton (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (T2Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact0 branchAxiom1) (fact11 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) :=
  propLogic9 (NormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (T2Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) (fact0 branchAxiom1) (fact8 branchAxiom1)
end conditionalProof33
open conditionalProof33 in
theorem conditionalWitness33 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (T0Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) ∧ (T1Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) ∧ (T2Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) ∧ (T25Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (RegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) ∧ (¬(CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(NormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(DiscreteTopology (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1)) ∧ (¬(CompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) ∧ (¬(ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki branchAxiom1))) :=
  ⟨(fact2 branchAxiom1), (fact1 branchAxiom1), (fact0 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact3 branchAxiom1), (fact6 branchAxiom1), (fact8 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact11 branchAxiom1), (fact19 branchAxiom1), (fact13 branchAxiom1), (fact20 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1)⟩

namespace conditionalProof37
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1) := TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : T0Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1) :=
  propLogic1 (T0Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (T1Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T2Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) := TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.not_t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T25Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic8 (T2Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (T25Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic6 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (T25Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(RegularSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic11 (RegularSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (T0Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (T25Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact1 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyRegularSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic6 (CompletelyRegularSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (RegularSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : R0Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1) :=
  propLogic1 (R0Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (T1Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(NormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic9 (CompletelyRegularSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (NormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (R0Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact7 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic6 (CompletelyNormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (NormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic8 (CompletelyNormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1) := TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.biconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1) :=
  propLogic0 (TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (PreconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) := TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.not_stronglyConnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic40 (TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact11 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic6 (TopologyByExample.ArcConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic40 (TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-locally-connected-implies-strongly-connected» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact11 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic8 (LocallyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic6 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) := TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.not_hasDispersionPoint branchAxiom1
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1) :=
  propLogic39 (TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (T1Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact0 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Subsingleton (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  have _h35 : Nonempty (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1) := TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.nonempty branchAxiom1
  propLogic8 (TopologyByExample.HasDispersionPoint (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (Subsingleton (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic21 (PreconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (Subsingleton (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact12 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic8 (T2Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic10 (T0Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact1 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic40 (TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact11 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (T2Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(DiscreteTopology (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic6 (DiscreteTopology (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1) := TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) := TopologyByExample.CompactParacompactProfiles.millerTwoLimit_not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1) := TopologyByExample.CompactParacompactProfiles.millerTwoLimit_paracompactSpace branchAxiom1
end conditionalProof37
open conditionalProof37 in
theorem conditionalWitness37 (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : (T0Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) ∧ (T1Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) ∧ (¬(T2Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(T25Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(RegularSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(NormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(DiscreteTopology (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) ∧ (¬(CompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1))) ∧ (ParacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit branchAxiom1)) :=
  ⟨(fact1 branchAxiom1), (fact0 branchAxiom1), (fact2 branchAxiom1), (fact3 branchAxiom1), (fact4 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact8 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact11 branchAxiom1), (fact19 branchAxiom1), (fact13 branchAxiom1), (fact20 branchAxiom1), (fact22 branchAxiom1), (fact23 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact27 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1)⟩

namespace conditionalProof53
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (T0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.Mysior :=
  propLogic1 (T0Space TopologyByExample.Mysior) (T1Space TopologyByExample.Mysior) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-t0» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact3 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic47 _ _ _ («conditional_rule.sum-t0» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact1 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-t1» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact2 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic47 _ _ _ («conditional_rule.sum-t1» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact9 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.Mysior :=
  propLogic1 (T2Space TopologyByExample.Mysior) (TotallySeparatedSpace TopologyByExample.Mysior) (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact15 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic47 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact8 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic1 (CompletelyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (NormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic0 (PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (R0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (NormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (R0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact20 branchAxiom1) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (T0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact22 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (T25Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space TopologyByExample.Mysior :=
  propLogic0 (TotallySeparatedSpace TopologyByExample.Mysior) (T25Space TopologyByExample.Mysior) (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic2 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact10 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic39 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact5 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-urysohn» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact25 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic47 _ _ _ («conditional_rule.sum-urysohn» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact24 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior) (TotallySeparatedSpace TopologyByExample.Mysior) (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic1 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact33 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-functionally-hausdorff» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact31 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic47 _ _ _ («conditional_rule.sum-functionally-hausdorff» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact23 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (RegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-regular» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact38 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic47 _ _ _ («conditional_rule.sum-regular» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact37 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic49 _ _ _ («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic1 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior) (TopologyByExample.MetacompactSpace TopologyByExample.Mysior) (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic10 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior) (TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) (NormalSpace TopologyByExample.Mysior) (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior))) (fact45 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(NormalSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-normal» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(NormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic49 _ _ _ («conditional_rule.sum-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic6 (CompletelyNormalSpace TopologyByExample.Mysior) (NormalSpace TopologyByExample.Mysior) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic49 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) (PerfectlyNormalSpace TopologyByExample.Mysior) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic49 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  have _h88 : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) := inferInstance
  have h90 : Nonempty TopologyByExample.Mysior := ⟨TopologyByExample.Mysior.infty⟩
  let : Nonempty TopologyByExample.Mysior := h90
  have _h89 : Nonempty ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  have _h93 : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) := inferInstance
  have h95 : Nonempty TopologyByExample.Mysior := ⟨TopologyByExample.Mysior.infty⟩
  let : Nonempty TopologyByExample.Mysior := h95
  have _h94 : Nonempty ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic6 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic4 (TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (T1Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact0 branchAxiom1) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) := TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS.not_totallySeparatedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic5 (ExtremallyDisconnected (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact8 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic6 (DiscreteTopology (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (ExtremallyDisconnected (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic9 (DiscreteTopology (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact59 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic8 (LocallyConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic9 (DiscreteTopology (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact0 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-locally-arc-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic6 (TopologyByExample.BiconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (PreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  have _h122 : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) := inferInstance
  have h124 : Nonempty TopologyByExample.Mysior := ⟨TopologyByExample.Mysior.infty⟩
  let : Nonempty TopologyByExample.Mysior := h124
  have _h123 : Nonempty ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-strongly-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) :=
  propLogic0 (TotallyDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic1 (TotallyDisconnectedSpace TopologyByExample.Mysior) (TotallySeparatedSpace TopologyByExample.Mysior) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.Mysior) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact4 branchAxiom1) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact74 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic47 _ _ _ («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact72 branchAxiom1) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact73 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic47 _ _ _ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact59 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-totally-separated» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic10 (T0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact1 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instScatteredSpace
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact84 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic47 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact0 branchAxiom1) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-discrete» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic11 (TopologicalSpace.MetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact0 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic52 _ _ _ («conditional_rule.sum-countably-metacompact» (X := (TopologyByExample.Mysior)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic49 _ _ _ («conditional_rule.sum-countably-metacompact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic12 (NormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (SigmaCompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact20 branchAxiom1) (fact8 branchAxiom1) (fact59 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic6 (CompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (SigmaCompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) :=
  propLogic13 (ParacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1))) (fact8 branchAxiom1) (fact0 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  propLogic51 _ _ _ («conditional_rule.sum-paracompact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1)) (Y := ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact98 branchAxiom1)
end conditionalProof53
open conditionalProof53 in
theorem conditionalWitness53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (T1Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (T2Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (T25Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (RegularSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(CompletelyRegularSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(NormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(CompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) ∧ (¬(ParacompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS branchAxiom1) ⊕ ((TopologyByExample.Mysior) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))))) :=
  ⟨(fact7 branchAxiom1), (fact13 branchAxiom1), (fact17 branchAxiom1), (fact30 branchAxiom1), (fact36 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact49 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact56 branchAxiom1), (fact57 branchAxiom1), (fact58 branchAxiom1), (fact64 branchAxiom1), (fact66 branchAxiom1), (fact68 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact81 branchAxiom1), (fact83 branchAxiom1), (fact86 branchAxiom1), (fact87 branchAxiom1), (fact89 branchAxiom1), (fact91 branchAxiom1), (fact94 branchAxiom1), (fact97 branchAxiom1), (fact99 branchAxiom1)⟩

namespace conditionalProof60
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (T0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.OmegaOne :=
  propLogic0 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T0Space TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic28 _ _ («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OmegaOne))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    exact (TopologyByExample.OrdinalSpace.scatteredSpace))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic0 (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (T0Space (OnePoint TopologyByExample.OmegaOne)) (T0Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact4 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-t0» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact1 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h21 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h20 : T2Space TopologyByExample.OmegaOne := propLogic0 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h21 (fact11 branchAxiom1)
    exact h20
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.OmegaOne :=
  propLogic1 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic28 _ _ («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OmegaOne))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h26 : ∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder := (by
      let α := (Ordinal.omega0 + 1 : Ordinal.{0})
      exact (TopologyByExample.OrdinalSpace.linearlyOrderable))
    exact h26
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  first
  | infer_instance
  |
    have h27 : (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder) → (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
      clear * -
      let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
    have h25 : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic0 (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h27 (fact15 branchAxiom1)
    exact h25
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic1 (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (T1Space (OnePoint TopologyByExample.OmegaOne)) (T1Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact14 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-t1» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact10 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic59 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne))) (fact12 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (T2Space (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact21 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact9 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic0 (TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (T25Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic123 _ _ _ («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.OmegaOne))) (fact12 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    exact (TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic2 (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (WeaklyLocallyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact16 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic39 (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact6 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (T25Space (OnePoint TopologyByExample.OmegaOne)) (T25Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T25Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact26 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-urysohn» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact25 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic1 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne))) (fact12 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic3 (CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OmegaOne)) (T0Space (OnePoint TopologyByExample.OmegaOne)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.OmegaOne))) (fact33 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  have h63 : ¬Order.IsSuccLimit ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.not_isSuccLimit_omega0_add_one
  (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_successor := h63
    exact (TopologyByExample.OrdinalSpace.compactSpace h_successor))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic0 (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (ParacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic127 (ParacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact36 branchAxiom1) (fact16 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic48 (T0Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact37 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic1 (TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.FunctionallyHausdorffSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact34 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-functionally-hausdorff» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact32 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic1 (CompletelyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (NormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic0 (PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (R0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (NormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (R0Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact44 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (RegularSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OmegaOne))) (fact12 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (RegularSpace (OnePoint TopologyByExample.OmegaOne)) (RegularSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (RegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact48 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-regular» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact47 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic1 (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne)) (CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (CompletelyRegularSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact33 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact46 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OmegaOne))) (fact12 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CountablyCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OmegaOne))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 (CountablyCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OmegaOne))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  have h104 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_countable := h104
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic0 (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologicalSpace.SeparableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 (∀ S : Set (Set (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  first
  | infer_instance
  |
    have h110 : (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder) → (∀ S : Set (Set (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
      clear * -
      let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
    have h105 : FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic48 (∀ S : Set (Set (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder) h110 (fact15 branchAxiom1) (fact60 branchAxiom1)
    exact h105
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic4 (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (FirstCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (SecondCountableTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact58 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic128 _ _ _ _ _ _ _ _ _ _ _ («conditional_rule.product-normal-compact-regular-second-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact54 branchAxiom1) (fact57 branchAxiom1) (fact35 branchAxiom1) (fact28 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact44 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.TychonoffPlank.not_completelyNormalSpace
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic49 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic8 (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic49 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  have _h121 : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) := inferInstance
  have _h122 : Nonempty (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := ⟨(OnePoint.infty, ⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩)⟩
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  have _h125 : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) := inferInstance
  have _h126 : Nonempty (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := ⟨(OnePoint.infty, ⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩)⟩
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic6 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic1 (TotallyDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) := TopologyByExample.Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) :=
  propLogic6 (DiscreteTopology (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) :=
  propLogic9 (DiscreteTopology (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact72 branchAxiom1) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic51 _ _ _ («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) :=
  propLogic8 (LocallyConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic51 _ _ _ («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) :=
  propLogic9 (DiscreteTopology (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact0 branchAxiom1) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic51 _ _ _ («conditional_rule.sum-locally-arc-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic6 (TopologyByExample.BiconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (PreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  have _h151 : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) := inferInstance
  have _h152 : Nonempty (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := ⟨(OnePoint.infty, ⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩)⟩
  propLogic50 _ («conditional_rule.sum-not-strongly-connected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic0 (TotallyDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic28 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic4 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) (T1Space (OnePoint TopologyByExample.OmegaOne)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.OmegaOne))) (fact85 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.OmegaOne))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic4 (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact58 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.TotallyPathDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact87 branchAxiom1) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact84 branchAxiom1) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic4 (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact5 branchAxiom1) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact86 branchAxiom1) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact72 branchAxiom1) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne))) (fact2 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic96 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne))) (fact12 branchAxiom1) (fact94 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic129 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne))) (fact95 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic48 (T0Space (OnePoint TopologyByExample.OmegaOne)) (TotallySeparatedSpace (OnePoint TopologyByExample.OmegaOne)) (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.OmegaOne))) (fact96 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (TotallySeparatedSpace (OnePoint TopologyByExample.OmegaOne)) (TotallySeparatedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TotallySeparatedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact97 branchAxiom1) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-totally-separated» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact24 branchAxiom1) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic51 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic3 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact85 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact0 branchAxiom1) (fact101 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic51 _ _ _ («conditional_rule.sum-discrete» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) :=
  propLogic11 (TopologicalSpace.MetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact0 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic51 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic51 _ _ _ («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic1 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) :=
  propLogic1 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact108 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic0 (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyParacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic0 (CountablyCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.CountablyParacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyMetacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic1 (TopologyByExample.CountablyMetacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.CountablyParacompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact111 branchAxiom1)
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  propLogic142 _ _ _ _ _ («conditional_rule.product-countably-metacompact-compact-factor» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) (fact55 branchAxiom1) (fact112 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
  propLogic47 _ _ _ («conditional_rule.sum-countably-metacompact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact109 branchAxiom1) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) :=
  propLogic13 (ParacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact9 branchAxiom1) (fact0 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) :=
  propLogic6 (CompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (ParacompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1))) (fact115 branchAxiom1)
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic51 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact116 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
  propLogic51 _ _ _ («conditional_rule.sum-paracompact» (X := (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1)) (Y := (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) (fact115 branchAxiom1)
end conditionalProof60
open conditionalProof60 in
theorem conditionalWitness60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (T1Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (T2Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (T25Space ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (RegularSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (CompletelyRegularSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (NormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (TotallySeparatedSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (¬(DiscreteTopology ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ (¬(CompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) ∧ (¬(ParacompactSpace ((TopologyByExample.Conj3ScatteredNormalZD.SpaceTS branchAxiom1) ⊕ (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) :=
  ⟨(fact8 branchAxiom1), (fact19 branchAxiom1), (fact23 branchAxiom1), (fact31 branchAxiom1), (fact41 branchAxiom1), (fact50 branchAxiom1), (fact53 branchAxiom1), (fact64 branchAxiom1), (fact66 branchAxiom1), (fact68 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact81 branchAxiom1), (fact82 branchAxiom1), (fact83 branchAxiom1), (fact90 branchAxiom1), (fact93 branchAxiom1), (fact99 branchAxiom1), (fact100 branchAxiom1), (fact102 branchAxiom1), (fact103 branchAxiom1), (fact105 branchAxiom1), (fact107 branchAxiom1), (fact114 branchAxiom1), (fact117 branchAxiom1), (fact118 branchAxiom1)⟩

namespace conditionalProof62
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h6 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h6
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h6
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic21 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h8 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h10 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h10
  have _h9 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h10
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-t0» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic8 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h17 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h19 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h19
  have _h18 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h19
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-t1» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (WithTopology Bool ⊤) := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic11 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤))) (fact9 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic54 (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤))) (fact8 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h30 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h32 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h32
  have _h31 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h32
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-t2» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic8 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h39 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h41 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h41
  have _h40 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h41
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-urysohn» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic1 (PreirreducibleSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (PreirreducibleSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic11 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤))) (fact18 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h52 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h54 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h54
  have _h53 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h54
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-functionally-hausdorff» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RealcompactSpace ℝ := inferInstance
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ℝ :=
  propLogic1 (CompletelyRegularSpace ℝ) (TopologyByExample.RealcompactSpace ℝ) (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ℝ :=
  propLogic0 (CompletelyRegularSpace ℝ) (RegularSpace ℝ) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ))) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic1 (CompletelyRegularSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (WithTopology Bool ⊤) :=
  propLogic0 (CompletelyRegularSpace (WithTopology Bool ⊤)) (RegularSpace (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤))) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic39 (RegularSpace (WithTopology Bool ⊤)) (RegularSpace ℝ) (RegularSpace (ℝ × WithTopology Bool ⊤)) (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact24 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic2 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact29 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic47 _ _ _ («conditional_rule.sum-regular» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact28 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic39 (CompletelyRegularSpace (WithTopology Bool ⊤)) (CompletelyRegularSpace ℝ) (CompletelyRegularSpace (ℝ × WithTopology Bool ⊤)) (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact23 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic1 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic47 _ _ _ («conditional_rule.sum-completely-regular» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact33 branchAxiom1) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) (TopologicalSpace.MetrizableSpace ℝ) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace ℝ :=
  propLogic0 (TopologicalSpace.MetrizableSpace ℝ) (ParacompactSpace ℝ) (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ℝ :=
  propLogic0 (TopologyByExample.RealcompactSpace ℝ) (T2Space ℝ) (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (ℝ))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ℝ :=
  propLogic2 (NormalSpace ℝ) (ParacompactSpace ℝ) (T2Space ℝ) (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℝ))) (fact39 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace ℝ :=
  propLogic0 (TopologicalSpace.MetrizableSpace ℝ) (PerfectlyNormalSpace ℝ) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic1 (TopologyByExample.CountablyParacompactSpace ℝ) (PerfectlyNormalSpace ℝ) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic130 _ _ _ _ _ _ _ _ _ _ _ («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact41 branchAxiom1) (fact43 branchAxiom1) (fact44 branchAxiom1) (fact27 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic47 _ _ _ («conditional_rule.sum-normal» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact46 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ℝ :=
  propLogic1 (CompletelyNormalSpace ℝ) (PerfectlyNormalSpace ℝ) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have h104 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h104
  have _h103 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h104
    exact (inferInstance))
  propLogic33 _ _ _ («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic47 _ _ _ («conditional_rule.sum-completely-normal» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact51 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic49 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  have h115 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h115
  have h117 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h117
  have h116 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h117
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h116
  have _h114 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  have _h118 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  have h122 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h122
  have h124 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h124
  have h123 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h124
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h123
  have _h121 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  have _h125 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic6 (TopologyByExample.ArcConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.PathPreconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic7 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact34 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic49 _ _ _ («conditional_rule.sum-locally-connected» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic8 (LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic49 _ _ _ («conditional_rule.sum-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic9 (DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact64 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic49 _ _ _ («conditional_rule.sum-locally-arc-connected» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic6 (TopologyByExample.BiconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PreconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.HasDispersionPoint ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  have h151 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h151
  have h153 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h153
  have h152 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h153
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h152
  have _h150 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  have _h154 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-strongly-connected» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic5 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤))) (fact0 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic54 (DiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤))) (fact72 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h164 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h166 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h166
  have _h165 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h166
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic21 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤))) (fact77 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h175 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h177 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h177
  have _h176 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h177
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-totally-disconnected» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic8 (T2Space (WithTopology Bool ⊤)) (TotallySeparatedSpace (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h184 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h186 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h186
  have _h185 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h186
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-totally-separated» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace ℝ :=
  propLogic1 (PreconnectedSpace ℝ) (TopologyByExample.PathPreconnectedSpace ℝ) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology ℝ) :=
  propLogic8 (CompactSpace ℝ) (IndiscreteTopology ℝ) (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic21 (PreconnectedSpace ℝ) (IndiscreteTopology ℝ) (ZeroDimensionalSpace ℝ) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ))) (fact85 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h197 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h199 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h199
  have _h198 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h199
    exact (inferInstance))
  propLogic131 _ _ _ («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic6 (TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h206 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h208 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h208
  have _h207 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h208
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-scattered» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ℝ) :=
  propLogic6 (DiscreteTopology ℝ) (ZeroDimensionalSpace ℝ) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℝ))) (fact88 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have h216 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h216
  have _h215 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h216
    exact (inferInstance))
  propLogic23 _ _ («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-discrete» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h223 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h225 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h225
  have _h224 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h225
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-metrizable» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) (TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (WithTopology Bool ⊤))) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h232 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h234 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h234
  have _h233 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h234
    exact (inferInstance))
  propLogic97 _ _ _ («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact100 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-completely-metrizable» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact101 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic49 _ _ _ («conditional_rule.sum-countably-metacompact» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h241 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h243 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h243
  have _h242 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h243
    exact (inferInstance))
  propLogic131 _ _ _ («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic51 _ _ _ («conditional_rule.sum-compact» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic49 _ _ _ («conditional_rule.sum-paracompact» (X := (ℝ × WithTopology Bool ⊤)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact106 branchAxiom1)
end conditionalProof62
open conditionalProof62 in
theorem conditionalWitness62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(T1Space ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(T2Space ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(T25Space ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (RegularSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyRegularSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (NormalSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyNormalSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(PerfectlyNormalSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyPathConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TotallySeparatedSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(DiscreteTopology ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(CompactSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(ParacompactSpace ((ℝ × WithTopology Bool ⊤) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  ⟨(fact4 branchAxiom1), (fact7 branchAxiom1), (fact13 branchAxiom1), (fact16 branchAxiom1), (fact21 branchAxiom1), (fact32 branchAxiom1), (fact36 branchAxiom1), (fact49 branchAxiom1), (fact52 branchAxiom1), (fact56 branchAxiom1), (fact57 branchAxiom1), (fact58 branchAxiom1), (fact59 branchAxiom1), (fact61 branchAxiom1), (fact63 branchAxiom1), (fact68 branchAxiom1), (fact69 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact76 branchAxiom1), (fact80 branchAxiom1), (fact83 branchAxiom1), (fact90 branchAxiom1), (fact93 branchAxiom1), (fact96 branchAxiom1), (fact99 branchAxiom1), (fact102 branchAxiom1), (fact103 branchAxiom1), (fact105 branchAxiom1), (fact107 branchAxiom1)⟩

namespace conditionalProof64
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.ErdosSpace :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace) (T2Space TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.ErdosSpace :=
  propLogic1 (T1Space TopologyByExample.ErdosSpace) (T2Space TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.ErdosSpace :=
  propLogic1 (T0Space TopologyByExample.ErdosSpace) (T1Space TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace))) (fact2 branchAxiom1)
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact3 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact2 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact1 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space TopologyByExample.ErdosSpace :=
  propLogic0 (TotallySeparatedSpace TopologyByExample.ErdosSpace) (T25Space TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ErdosSpace))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic2 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact7 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic39 (RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact5 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-urysohn» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact12 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosSpace :=
  propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosSpace) (TotallySeparatedSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosSpace))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic1 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact19 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-functionally-hausdorff» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact17 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.ErdosSpace :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace) (RegularSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosSpace))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-regular» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact22 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.ErdosSpace :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace) (ParacompactSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosSpace))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace TopologyByExample.ErdosSpace :=
  propLogic2 (NormalSpace TopologyByExample.ErdosSpace) (ParacompactSpace TopologyByExample.ErdosSpace) (T2Space TopologyByExample.ErdosSpace) (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosSpace))) (fact24 branchAxiom1) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space TopologyByExample.ErdosSpace :=
  propLogic1 (R0Space TopologyByExample.ErdosSpace) (RegularSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.ErdosSpace))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.ErdosSpace :=
  propLogic2 (CompletelyRegularSpace TopologyByExample.ErdosSpace) (NormalSpace TopologyByExample.ErdosSpace) (R0Space TopologyByExample.ErdosSpace) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosSpace))) (fact25 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact27 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-normal» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact25 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.ErdosSpace :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace) (PerfectlyNormalSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosSpace))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.ErdosSpace :=
  propLogic1 (CompletelyNormalSpace TopologyByExample.ErdosSpace) (PerfectlyNormalSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosSpace))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact33 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic52 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  have _h64 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h65 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  have _h68 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h69 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic6 (TopologyByExample.ArcConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic1 (TotallyDisconnectedSpace TopologyByExample.ErdosSpace) (TotallySeparatedSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.ErdosSpace) :=
  propLogic6 (DiscreteTopology TopologyByExample.ErdosSpace) (ZeroDimensionalSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic9 (DiscreteTopology TopologyByExample.ErdosSpace) (LocallyConnectedSpace TopologyByExample.ErdosSpace) (TotallyDisconnectedSpace TopologyByExample.ErdosSpace) (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace))) (fact42 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic8 (LocallyConnectedSpace TopologyByExample.ErdosSpace) (LocallyPathConnectedSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic6 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosSpace) (LocallyPathConnectedSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ErdosSpace))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-locally-arc-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic6 (TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (PreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (TopologyByExample.HasDispersionPoint ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  have _h94 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h95 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-strongly-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.ErdosSpace) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosSpace))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic4 (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact4 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 (TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact54 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact42 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic48 (T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact18 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic55 _ _ _ («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact11 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosSpace) :=
  propLogic27 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace) (TopologyByExample.ScatteredSpace TopologyByExample.ErdosSpace) (ZeroDimensionalSpace TopologyByExample.ErdosSpace) (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace))) (fact0 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-discrete» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic52 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) := TopologyByExample.ErdosSpace.not_secondCategory
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(BaireSpace TopologyByExample.ErdosSpace) :=
  have _h126 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  propLogic6 (BaireSpace TopologyByExample.ErdosSpace) (¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.ErdosSpace))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosSpace) :=
  propLogic8 (BaireSpace TopologyByExample.ErdosSpace) (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ErdosSpace))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic52 _ _ _ («conditional_rule.sum-countably-metacompact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact35 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_sigmaCompactSpace
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.ErdosSpace) :=
  propLogic6 (CompactSpace TopologyByExample.ErdosSpace) (SigmaCompactSpace TopologyByExample.ErdosSpace) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic58 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic52 _ _ _ («conditional_rule.sum-paracompact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1))) (fact75 branchAxiom1)
end conditionalProof64
open conditionalProof64 in
theorem conditionalWitness64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T1Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T2Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T25Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (RegularSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyRegularSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (NormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyNormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ArcConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallySeparatedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(ParacompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  ⟨(fact6 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact16 branchAxiom1), (fact21 branchAxiom1), (fact23 branchAxiom1), (fact28 branchAxiom1), (fact31 branchAxiom1), (fact34 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact51 branchAxiom1), (fact52 branchAxiom1), (fact53 branchAxiom1), (fact57 branchAxiom1), (fact58 branchAxiom1), (fact60 branchAxiom1), (fact61 branchAxiom1), (fact63 branchAxiom1), (fact64 branchAxiom1), (fact66 branchAxiom1), (fact70 branchAxiom1), (fact71 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1)⟩

namespace conditionalProof80
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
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
    have h10 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) h11 (fact3 branchAxiom1)
    exact h10
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.LongRay :=
  propLogic1 (T1Space TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic28 _ _ («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  have _h14 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic1 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay)) (T1Space (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.LongRay))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.LongRay :=
  propLogic1 (T0Space TopologyByExample.LongRay) (T1Space TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic28 _ _ («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-t0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact8 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-t1» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact1 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic59 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact0 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact17 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact19 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic123 _ _ _ («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-urysohn» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact21 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 (CompletelyRegularSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.LongRay)) (T0Space (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.LongRay))) (fact24 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact20 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact27 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact19 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact17 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h64 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h63 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) h64 (fact3 branchAxiom1)
    exact h63
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic34 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay))) (fact33 branchAxiom1) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact16 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 (PreconnectedSpace TopologyByExample.LongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic38 _ _ _ («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay))) (fact40 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact39 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic6 (TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic73 _ _ _ _ _ («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h87 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h86 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic39 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) h87 (fact51 branchAxiom1) (fact43 branchAxiom1)
    exact h86
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact50 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic40 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay))) (fact43 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic60 (TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.LongRay)) (T2Space (OnePoint TopologyByExample.LongRay)) (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (OnePoint TopologyByExample.LongRay))) (fact43 branchAxiom1) (fact14 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic126 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact8 branchAxiom1) (fact17 branchAxiom1) (fact50 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  have _h100 : Nontrivial (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic77 _ _ _ _ _ _ («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact39 branchAxiom1) (fact43 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic8 (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic40 (NormalSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.LongRay)) (TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (OnePoint TopologyByExample.LongRay))) (fact31 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic0 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay) (LocallyPathConnectedSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay))) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic6 (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic6 (DiscreteTopology TopologyByExample.LongRay) (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic54 (DiscreteTopology TopologyByExample.LongRay) (LocallyPathConnectedSpace TopologyByExample.LongRay) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay))) (fact66 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic21 (PreconnectedSpace TopologyByExample.LongRay) (DiscreteTopology TopologyByExample.LongRay) (TotallyDisconnectedSpace TopologyByExample.LongRay) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay))) (fact42 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-totally-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact73 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic8 (TotallyDisconnectedSpace TopologyByExample.LongRay) (TotallySeparatedSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay))) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic6 (IndiscreteTopology TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic21 (PreconnectedSpace TopologyByExample.LongRay) (IndiscreteTopology TopologyByExample.LongRay) (ZeroDimensionalSpace TopologyByExample.LongRay) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay))) (fact42 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay))) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic62 (DiscreteTopology TopologyByExample.LongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay) (TopologyByExample.ScatteredSpace TopologyByExample.LongRay) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay))) (fact65 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic140 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic23 _ _ («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.LongRay))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic73 _ _ _ _ _ («conditional_rule.wedge-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.LongRay)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint TopologyByExample.LongRay))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic73 _ _ _ _ _ («conditional_rule.wedge-completely-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic9 (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (CompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.LongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact97 branchAxiom1)
end conditionalProof80
open conditionalProof80 in
theorem conditionalWitness80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.LongRay)))) :=
  ⟨(fact11 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact23 branchAxiom1), (fact26 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact44 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact53 branchAxiom1), (fact55 branchAxiom1), (fact57 branchAxiom1), (fact60 branchAxiom1), (fact61 branchAxiom1), (fact64 branchAxiom1), (fact71 branchAxiom1), (fact74 branchAxiom1), (fact77 branchAxiom1), (fact81 branchAxiom1), (fact84 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1), (fact90 branchAxiom1), (fact91 branchAxiom1), (fact95 branchAxiom1), (fact98 branchAxiom1)⟩

namespace conditionalProof88
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h11 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h10 : T2Space TopologyByExample.OpenLongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h11 (fact3 branchAxiom1)
    exact h10
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h14 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic1 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) (T1Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 (T0Space TopologyByExample.OpenLongRay) (T1Space TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay))) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-t0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact8 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-t1» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact1 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic59 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact0 branchAxiom1) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact17 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact19 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T25Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic123 _ _ _ («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.OpenLongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-urysohn» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact21 branchAxiom1) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OpenLongRay)) (T0Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact24 branchAxiom1) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact20 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact27 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact19 branchAxiom1) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay))) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact17 branchAxiom1) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h64 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h63 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h64 (fact3 branchAxiom1)
    exact h63
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic34 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay))) (fact33 branchAxiom1) (fact4 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact16 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic6 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay))) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic38 _ _ _ («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay))) (fact41 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact39 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic4 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact39 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 (TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact47 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic61 (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact51 branchAxiom1) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact53 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic6 (TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic126 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact8 branchAxiom1) (fact17 branchAxiom1) (fact53 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h102 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic77 _ _ _ _ _ _ («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact39 branchAxiom1) (fact44 branchAxiom1) (fact61 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic6 (IndiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 (CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay)) (IndiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact24 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact65 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (LocallyPathConnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic6 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay))) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic54 (DiscreteTopology TopologyByExample.OpenLongRay) (LocallyPathConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay))) (fact68 branchAxiom1) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic21 (PreconnectedSpace TopologyByExample.OpenLongRay) (DiscreteTopology TopologyByExample.OpenLongRay) (TotallyDisconnectedSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay))) (fact43 branchAxiom1) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.OpenLongRay))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-totally-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic8 (TotallyDisconnectedSpace TopologyByExample.OpenLongRay) (TotallySeparatedSpace TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic6 (IndiscreteTopology TopologyByExample.OpenLongRay) (PerfectlyNormalSpace TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic21 (PreconnectedSpace TopologyByExample.OpenLongRay) (IndiscreteTopology TopologyByExample.OpenLongRay) (ZeroDimensionalSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay))) (fact43 branchAxiom1) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay))) (fact81 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic62 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay))) (fact67 branchAxiom1) (fact70 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic140 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic23 _ _ («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.OpenLongRay))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic73 _ _ _ _ _ («conditional_rule.wedge-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic5 (TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) (LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact54 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic73 _ _ _ _ _ («conditional_rule.wedge-completely-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic9 (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (CompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact95 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact2 branchAxiom1) (fact7 branchAxiom1) (fact99 branchAxiom1)
end conditionalProof88
open conditionalProof88 in
theorem conditionalWitness88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (OnePoint TopologyByExample.OpenLongRay)))) :=
  ⟨(fact11 branchAxiom1), (fact12 branchAxiom1), (fact15 branchAxiom1), (fact23 branchAxiom1), (fact26 branchAxiom1), (fact29 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact45 branchAxiom1), (fact50 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact57 branchAxiom1), (fact59 branchAxiom1), (fact62 branchAxiom1), (fact63 branchAxiom1), (fact66 branchAxiom1), (fact73 branchAxiom1), (fact76 branchAxiom1), (fact79 branchAxiom1), (fact83 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1), (fact90 branchAxiom1), (fact92 branchAxiom1), (fact93 branchAxiom1), (fact97 branchAxiom1), (fact100 branchAxiom1)⟩

namespace conditionalProof89
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic14 _ («conditional_rule.uniform-cone-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h14 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h14
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h14
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic21 (IndiscreteTopology (WithTopology (ℕ) ⊤)) (Subsingleton (WithTopology (ℕ) ⊤)) (T0Space (WithTopology (ℕ) ⊤)) (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤))) (fact4 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  have _h16 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have h18 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h18
  have _h17 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h18
    exact (inferInstance))
  propLogic52 _ _ _ («conditional_rule.product-t0» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic147 _ _ («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-t0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic8 (T0Space (WithTopology (ℕ) ⊤)) (T1Space (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤))) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  have _h27 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have h29 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h29
  have _h28 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h29
    exact (inferInstance))
  propLogic52 _ _ _ («conditional_rule.product-t1» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact10 branchAxiom1)
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic147 _ _ («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-t1» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 (IndiscreteTopology (WithTopology (ℕ) ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic11 (TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) (Countable (WithTopology (ℕ) ⊤)) (Subsingleton (WithTopology (ℕ) ⊤)) (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤))) (fact15 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic54 (TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤)) (T2Space (WithTopology (ℕ) ⊤)) (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤))) (fact14 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  have _h42 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have h44 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h44
  have _h43 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h44
    exact (inferInstance))
  propLogic52 _ _ _ («conditional_rule.product-t2» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic23 _ _ («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic8 (T2Space (WithTopology (ℕ) ⊤)) (T25Space (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  have _h53 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have h55 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h55
  have _h54 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h55
    exact (inferInstance))
  propLogic52 _ _ _ («conditional_rule.product-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact21 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic147 _ _ («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-urysohn» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact23 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreirreducibleSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 (PreirreducibleSpace (WithTopology (ℕ) ⊤)) (IndiscreteTopology (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℕ) ⊤))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.StronglyConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 (PreirreducibleSpace (WithTopology (ℕ) ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℕ) ⊤))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℕ) ⊤)) :=
  propLogic11 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℕ) ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology (ℕ) ⊤)) (Subsingleton (WithTopology (ℕ) ⊤)) (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℕ) ⊤))) (fact26 branchAxiom1) (fact5 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  have _h68 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have h70 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h70
  have _h69 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h70
    exact (inferInstance))
  propLogic52 _ _ _ («conditional_rule.product-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic147 _ _ («conditional_rule.uniform-cone-functionally-hausdorff» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic101 _ _ _ _ _ («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact32 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic0 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (RegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) (RegularSpace TopologyByExample.BernsteinPlane.carrier) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 (IndiscreteTopology (WithTopology (ℕ) ⊤)) (ZeroDimensionalSpace (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 (CompletelyRegularSpace (WithTopology (ℕ) ⊤)) (ZeroDimensionalSpace (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤))) (fact38 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 (CompletelyRegularSpace (WithTopology (ℕ) ⊤)) (RegularSpace (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤))) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)) :=
  propLogic2 (RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) (RegularSpace TopologyByExample.BernsteinPlane.carrier) (RegularSpace (WithTopology (ℕ) ⊤)) (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact37 branchAxiom1) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic0 (RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) (RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact35 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) (ParacompactSpace TopologyByExample.BernsteinPlane.carrier) (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) (T2Space TopologyByExample.BernsteinPlane.carrier) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 (NormalSpace TopologyByExample.BernsteinPlane.carrier) (ParacompactSpace TopologyByExample.BernsteinPlane.carrier) (T2Space TopologyByExample.BernsteinPlane.carrier) (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact44 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 (T1Space TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 (R0Space TopologyByExample.BernsteinPlane.carrier) (T1Space TopologyByExample.BernsteinPlane.carrier) (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact48 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 (CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier) (NormalSpace TopologyByExample.BernsteinPlane.carrier) (R0Space TopologyByExample.BernsteinPlane.carrier) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact46 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)) :=
  propLogic2 (CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) (CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier) (CompletelyRegularSpace (WithTopology (ℕ) ⊤)) (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact50 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic17 _ _ («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact34 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier) (PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 (TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier) (PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ _ («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact46 branchAxiom1) (fact55 branchAxiom1) (fact56 branchAxiom1) (fact40 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)) :=
  have h126 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h126
  have _h125 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h126
    exact (inferInstance))
  propLogic18 _ _ _ («conditional_rule.product-indiscrete-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact4 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic19 _ _ _ («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact58 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact32 branchAxiom1) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)) :=
  have h135 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h135
  have _h134 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h135
    exact (inferInstance))
  propLogic16 _ _ _ («conditional_rule.product-indiscrete-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact4 branchAxiom1) (fact54 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic20 _ _ («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic1 (CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact31 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic14 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic1 (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact70 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic4 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact70 branchAxiom1) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact75 branchAxiom1) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic61 (TopologyByExample.ArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic14 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact77 branchAxiom1) (fact78 branchAxiom1)
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 (IndiscreteTopology (WithTopology (ℕ) ⊤)) (LocallyPathConnectedSpace (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology (ℕ) ⊤))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 (LocallyConnectedSpace (WithTopology (ℕ) ⊤)) (LocallyPathConnectedSpace (WithTopology (ℕ) ⊤)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℕ) ⊤))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)) :=
  propLogic2 (LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) (LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier) (LocallyConnectedSpace (WithTopology (ℕ) ⊤)) (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact81 branchAxiom1) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  propLogic0 (LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) (LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic99 _ _ _ _ _ («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact80 branchAxiom1) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 (LindelofSpace TopologyByExample.BernsteinPlane.carrier) (SecondCountableTopology TopologyByExample.BernsteinPlane.carrier) (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic21 (LindelofSpace TopologyByExample.BernsteinPlane.carrier) (SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) (WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact88 branchAxiom1) (fact89 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) (WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 (DiscreteTopology TopologyByExample.BernsteinPlane.carrier) (LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier))) (fact47 branchAxiom1) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))) :=
  have _h185 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have h187 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h187
  have _h186 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h187
    exact (inferInstance))
  propLogic58 _ _ _ («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (WithTopology (ℕ) ⊤))) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic23 _ _ («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fact93 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic6 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact94 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic100 _ _ _ _ _ («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  have h199 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h199
  have h201 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h201
  have h200 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h201
    exact (inferInstance))
  let : Nonempty (WithTopology (ℕ) ⊤) := h200
  have _h198 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)) := inferInstance
  propLogic50 _ («conditional_rule.uniform-cone-not-biconnected» (X := ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  have _h204 : Nontrivial (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  propLogic114 _ _ _ _ _ _ («conditional_rule.wedge-not-biconnected-right» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact70 branchAxiom1) (fact72 branchAxiom1) (fact99 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) (fact100 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic10 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact34 branchAxiom1) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact105 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic54 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact74 branchAxiom1) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact107 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic21 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact70 branchAxiom1) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-totally-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact109 branchAxiom1)
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact109 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact111 branchAxiom1)
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic21 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact80 branchAxiom1) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic61 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic62 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact115 branchAxiom1) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact116 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic104 _ _ _ _ _ («conditional_rule.wedge-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact119 branchAxiom1)
@[nolint unusedArguments]
theorem fact121 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact119 branchAxiom1)
@[nolint unusedArguments]
theorem fact122 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic104 _ _ _ _ _ («conditional_rule.wedge-completely-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact121 branchAxiom1)
@[nolint unusedArguments]
theorem fact123 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic104 _ _ _ _ _ («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact124 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact125 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic9 (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1) (fact124 branchAxiom1)
@[nolint unusedArguments]
theorem fact126 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (CompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact125 branchAxiom1)
@[nolint unusedArguments]
theorem fact127 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic104 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact126 branchAxiom1)
@[nolint unusedArguments]
theorem fact128 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact129 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) :=
  propLogic103 _ _ _ _ _ («conditional_rule.wedge-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact128 branchAxiom1)
end conditionalProof89
open conditionalProof89 in
theorem conditionalWitness89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) ∧ (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) ∧ (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) ∧ (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤))))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) ∧ (¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) × (WithTopology (ℕ) ⊤)))))) :=
  ⟨(fact9 branchAxiom1), (fact13 branchAxiom1), (fact20 branchAxiom1), (fact24 branchAxiom1), (fact30 branchAxiom1), (fact43 branchAxiom1), (fact53 branchAxiom1), (fact61 branchAxiom1), (fact65 branchAxiom1), (fact69 branchAxiom1), (fact73 branchAxiom1), (fact76 branchAxiom1), (fact79 branchAxiom1), (fact86 branchAxiom1), (fact95 branchAxiom1), (fact97 branchAxiom1), (fact100 branchAxiom1), (fact101 branchAxiom1), (fact104 branchAxiom1), (fact108 branchAxiom1), (fact110 branchAxiom1), (fact112 branchAxiom1), (fact114 branchAxiom1), (fact117 branchAxiom1), (fact118 branchAxiom1), (fact120 branchAxiom1), (fact122 branchAxiom1), (fact123 branchAxiom1), (fact127 branchAxiom1), (fact129 branchAxiom1)⟩

namespace conditionalProof104
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (T0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic14 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.OpenExtension ℚ)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h18 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h17 : T2Space TopologyByExample.OpenLongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h18 (fact6 branchAxiom1)
    exact h17
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay))) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h21 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic1 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) (T1Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact9 branchAxiom1)
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace ℚ := inferInstance
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ℚ :=
  propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (T2Space ℚ) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ℚ :=
  propLogic1 (T1Space ℚ) (T2Space ℚ) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ℚ :=
  propLogic1 (T0Space ℚ) (T1Space ℚ) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ))) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.OpenExtension ℚ) :=
  propLogic28 _ _ («conditional_rule.open-extension-t0» (X := (ℚ))) (fact14 branchAxiom1)
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic28 _ _ («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenExtension ℚ))) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 (T0Space TopologyByExample.OpenLongRay) (T1Space TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay))) (fact8 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay))) (fact17 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact16 branchAxiom1) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-t0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact4 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic14 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.OpenExtension ℚ)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable ℚ := inferInstance
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic1 (Cardinal.mk ℚ < Cardinal.continuum) (Countable ℚ) (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ℚ) :=
  propLogic6 (DiscreteTopology ℚ) (WeaklyLocallyCompactSpace ℚ) (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ))) (fact24 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic10 (Cardinal.mk ℚ < Cardinal.continuum) (DiscreteTopology ℚ) (TopologyByExample.LocallyArcConnectedSpace ℚ) (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2)) (fact23 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic22 (TopologyByExample.LocallyArcConnectedSpace ℚ) (LocallyPathConnectedSpace ℚ) (T2Space ℚ) (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ))) (fact12 branchAxiom1) (fact26 branchAxiom1)
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic140 _ _ («conditional_rule.open-extension-locally-path-connected» (X := (ℚ))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic140 _ _ («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ℚ))) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic6 (IndiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(R0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic22 (IndiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (R0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact21 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic8 (R0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (T1Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-t1» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact33 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenExtension ℚ)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (TopologyByExample.OpenExtension ℚ) :=
  propLogic28 _ _ («conditional_rule.open-extension-countable» (X := (ℚ))) (fact22 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic28 _ _ («conditional_rule.open-extension-countable» (X := (TopologyByExample.OpenExtension ℚ))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton ℚ) :=
  propLogic8 (DiscreteTopology ℚ) (Subsingleton ℚ) (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℚ))) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic66 (TopologyByExample.HasIsolatedPoint ℚ) (TopologyByExample.ScatteredSpace ℚ) (Subsingleton ℚ) (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (ℚ)) (h2 := h2)) (fact38 branchAxiom1) (fact39 branchAxiom1)
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic140 _ _ («conditional_rule.open-extension-scattered» (X := (ℚ))) (fact40 branchAxiom1)
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic140 _ _ («conditional_rule.open-extension-scattered» (X := (TopologyByExample.OpenExtension ℚ))) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic118 (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Countable (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (T2Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact35 branchAxiom1) (fact37 branchAxiom1) (fact42 branchAxiom1)
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic8 (T2Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (T25Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-urysohn» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-urysohn» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic6 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (T25Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic80 _ _ _ _ _ («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact50 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic11 (RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (T25Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact16 branchAxiom1) (fact46 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact52 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic14 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.OpenExtension ℚ)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic44 (CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (IndiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact55 branchAxiom1) (fact30 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic80 _ _ _ _ _ («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic14 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.OpenExtension ℚ)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ _ _ («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay))) (fact7 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact61 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact60 branchAxiom1) (fact64 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace ℚ :=
  propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (PerfectlyNormalSpace ℚ) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ℚ :=
  propLogic1 (CompletelyNormalSpace ℚ) (PerfectlyNormalSpace ℚ) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ))) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic28 _ _ («conditional_rule.open-extension-completely-normal» (X := (ℚ))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic28 _ _ («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.OpenExtension ℚ))) (fact68 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h131 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h130 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h131 (fact6 branchAxiom1)
    exact h130
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic34 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay))) (fact70 branchAxiom1) (fact7 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact69 branchAxiom1) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic81 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact59 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) := by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic14 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.OpenExtension ℚ)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic6 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay))) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic38 _ _ _ («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay))) (fact81 branchAxiom1) (fact83 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic32 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact79 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic81 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact78 branchAxiom1) (fact85 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic4 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact78 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) :=
  propLogic14 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.OpenExtension ℚ)))
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 (TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact90 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ _ _ _ («conditional_rule.wedge-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact89 branchAxiom1) (fact91 branchAxiom1)
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact88 branchAxiom1) (fact92 branchAxiom1)
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace ℚ :=
  propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (ParacompactSpace ℚ) (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ℚ :=
  propLogic2 (NormalSpace ℚ) (ParacompactSpace ℚ) (T2Space ℚ) (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ))) (fact94 branchAxiom1) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ℚ :=
  propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (RegularSpace ℚ) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ))) (fact11 branchAxiom1)
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space ℚ :=
  propLogic1 (R0Space ℚ) (RegularSpace ℚ) (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ))) (fact96 branchAxiom1)
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ℚ :=
  propLogic2 (CompletelyRegularSpace ℚ) (NormalSpace ℚ) (R0Space ℚ) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ))) (fact95 branchAxiom1) (fact97 branchAxiom1)
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ℚ :=
  propLogic39 (CompletelyRegularSpace ℚ) (Countable ℚ) (ZeroDimensionalSpace ℚ) (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ))) (fact22 branchAxiom1) (fact98 branchAxiom1)
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ℚ) :=
  propLogic7 (LocallyConnectedSpace ℚ) (LocallyPathConnectedSpace ℚ) (ZeroDimensionalSpace ℚ) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ))) (fact99 branchAxiom1) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic140 _ _ («conditional_rule.open-extension-locally-connected» (X := (ℚ))) (fact100 branchAxiom1)
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic140 _ _ («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.OpenExtension ℚ))) (fact101 branchAxiom1)
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic6 (DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic8 (DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Subsingleton (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact103 branchAxiom1)
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic11 (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Countable (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Subsingleton (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)))) (fact37 branchAxiom1) (fact104 branchAxiom1)
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic41 _ _ _ _ _ («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact105 branchAxiom1)
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic80 _ _ _ _ _ («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact106 branchAxiom1)
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic43 _ _ _ _ _ («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact102 branchAxiom1)
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact108 branchAxiom1)
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact111 branchAxiom1)
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic6 (TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay))) (fact110 branchAxiom1)
@[nolint unusedArguments]
theorem fact114 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ _ _ _ («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact113 branchAxiom1)
@[nolint unusedArguments]
theorem fact115 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact114 branchAxiom1)
@[nolint unusedArguments]
theorem fact116 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension ℚ)) :=
  have _h210 : Nonempty ℚ := inferInstance
  propLogic50 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact117 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) :=
  propLogic76 _ _ («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.OpenExtension ℚ))) (fact116 branchAxiom1)
@[nolint unusedArguments]
theorem fact118 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h213 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic77 _ _ _ _ _ _ («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ))) (Y := (OnePoint TopologyByExample.OpenLongRay))) (fact5 branchAxiom1) (fact10 branchAxiom1) (fact79 branchAxiom1) (fact84 branchAxiom1) (fact117 branchAxiom1)
@[nolint unusedArguments]
theorem fact119 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact118 branchAxiom1)
@[nolint unusedArguments]
theorem fact120 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  have _h216 : Nontrivial (TopologyByExample.NyikosArcSpace branchAxiom1) := inferInstance
  propLogic77 _ _ _ _ _ _ («conditional_rule.wedge-not-biconnected-right» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact78 branchAxiom1) (fact85 branchAxiom1) (fact119 branchAxiom1)
@[nolint unusedArguments]
theorem fact121 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) (fact120 branchAxiom1)
@[nolint unusedArguments]
theorem fact122 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : R0Space (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (T1Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact123 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (NormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (R0Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact60 branchAxiom1) (fact122 branchAxiom1)
@[nolint unusedArguments]
theorem fact124 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact125 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic10 (CompletelyRegularSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (IndiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact123 branchAxiom1) (fact124 branchAxiom1)
@[nolint unusedArguments]
theorem fact126 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact125 branchAxiom1)
@[nolint unusedArguments]
theorem fact127 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact128 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.FullyT4Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact127 branchAxiom1)
@[nolint unusedArguments]
theorem fact129 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic54 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact87 branchAxiom1) (fact128 branchAxiom1)
@[nolint unusedArguments]
theorem fact130 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact129 branchAxiom1)
@[nolint unusedArguments]
theorem fact131 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic21 (PreconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact78 branchAxiom1) (fact128 branchAxiom1)
@[nolint unusedArguments]
theorem fact132 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-totally-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact131 branchAxiom1)
@[nolint unusedArguments]
theorem fact133 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TotallyDisconnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TotallySeparatedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact131 branchAxiom1)
@[nolint unusedArguments]
theorem fact134 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact133 branchAxiom1)
@[nolint unusedArguments]
theorem fact135 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic1 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact136 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic21 (LocallyConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (ZeroDimensionalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact135 branchAxiom1) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact137 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact136 branchAxiom1)
@[nolint unusedArguments]
theorem fact138 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1) :=
  propLogic61 (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact139 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic62 (DiscreteTopology (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.ScatteredSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact138 branchAxiom1) (fact128 branchAxiom1)
@[nolint unusedArguments]
theorem fact140 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact139 branchAxiom1)
@[nolint unusedArguments]
theorem fact141 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic84 _ _ _ _ _ («conditional_rule.wedge-discrete» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact128 branchAxiom1)
@[nolint unusedArguments]
theorem fact142 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact76 branchAxiom1)
@[nolint unusedArguments]
theorem fact143 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact142 branchAxiom1)
@[nolint unusedArguments]
theorem fact144 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact142 branchAxiom1)
@[nolint unusedArguments]
theorem fact145 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic84 _ _ _ _ _ («conditional_rule.wedge-completely-metrizable» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact144 branchAxiom1)
@[nolint unusedArguments]
theorem fact146 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic84 _ _ _ _ _ («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact147 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact148 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic9 (TopologyByExample.MetacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (T2Space (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact0 branchAxiom1) (fact147 branchAxiom1)
@[nolint unusedArguments]
theorem fact149 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic6 (CompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (SigmaCompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact148 branchAxiom1)
@[nolint unusedArguments]
theorem fact150 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic84 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact149 branchAxiom1)
@[nolint unusedArguments]
theorem fact151 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) :=
  propLogic8 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (ParacompactSpace (TopologyByExample.NyikosArcSpace branchAxiom1)) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1))) (fact75 branchAxiom1)
@[nolint unusedArguments]
theorem fact152 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-paracompact» (X := (TopologyByExample.NyikosArcSpace branchAxiom1)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) (fact2 branchAxiom1) (fact3 branchAxiom1) (fact151 branchAxiom1)
end conditionalProof104
open conditionalProof104 in
theorem conditionalWitness104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.NyikosArcSpace branchAxiom1) (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension ℚ)) (OnePoint TopologyByExample.OpenLongRay))))) :=
  ⟨(fact20 branchAxiom1), (fact34 branchAxiom1), (fact45 branchAxiom1), (fact48 branchAxiom1), (fact51 branchAxiom1), (fact54 branchAxiom1), (fact58 branchAxiom1), (fact65 branchAxiom1), (fact73 branchAxiom1), (fact77 branchAxiom1), (fact86 branchAxiom1), (fact93 branchAxiom1), (fact107 branchAxiom1), (fact109 branchAxiom1), (fact112 branchAxiom1), (fact115 branchAxiom1), (fact120 branchAxiom1), (fact121 branchAxiom1), (fact126 branchAxiom1), (fact130 branchAxiom1), (fact132 branchAxiom1), (fact134 branchAxiom1), (fact137 branchAxiom1), (fact140 branchAxiom1), (fact141 branchAxiom1), (fact143 branchAxiom1), (fact145 branchAxiom1), (fact146 branchAxiom1), (fact150 branchAxiom1), (fact152 branchAxiom1)⟩

namespace conditionalProof107
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic1 (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact0 branchAxiom1)
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  have _h5 : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
  propLogic1 (TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 (T1Space TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h10 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic1 (TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space) (T1Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic1 (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (T1Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact1 branchAxiom1)
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 (T0Space TopologyByExample.SineInsertionConstruction.Space) (T1Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-t0» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact6 branchAxiom1) (fact7 branchAxiom1)
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact1 branchAxiom1) (fact4 branchAxiom1)
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder := by exact ⟨inferInstance, inferInstance⟩
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h21 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h20 : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic0 (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) h21 (fact10 branchAxiom1)
    exact h20
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact11 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic2 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact11 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic39 (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (T25Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact6 branchAxiom1) (fact16 branchAxiom1)
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact18 branchAxiom1)
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SineInsertionConstruction.Space) (T25Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-urysohn» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact17 branchAxiom1) (fact20 branchAxiom1)
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic2 (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact16 branchAxiom1) (fact15 branchAxiom1)
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic3 (CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (T0Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact22 branchAxiom1) (fact6 branchAxiom1)
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic81 _ _ _ _ _ («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact23 branchAxiom1) (fact19 branchAxiom1)
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact16 branchAxiom1) (fact25 branchAxiom1)
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact27 branchAxiom1)
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact25 branchAxiom1) (fact28 branchAxiom1)
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic81 _ _ _ _ _ («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact22 branchAxiom1) (fact29 branchAxiom1)
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic1 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 (CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact32 branchAxiom1)
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (NormalSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact27 branchAxiom1) (fact13 branchAxiom1)
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact33 branchAxiom1) (fact34 branchAxiom1)
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic81 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact32 branchAxiom1) (fact37 branchAxiom1)
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact31 branchAxiom1) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic81 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact40 branchAxiom1) (fact41 branchAxiom1)
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 (TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (Subsingleton TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact43 branchAxiom1)
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic44 (TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (Subsingleton TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact3 branchAxiom1) (fact44 branchAxiom1)
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 (TopologyByExample.ArcConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact45 branchAxiom1)
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic80 _ _ _ _ _ («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact47 branchAxiom1)
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact53 branchAxiom1)
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic8 (CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic8 (Finite (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact56 branchAxiom1)
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic139 (TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (Subsingleton (TopologyByExample.SuslinLine.Space branchAxiom1)) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact15 branchAxiom1) (fact11 branchAxiom1) (fact57 branchAxiom1)
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.HasDispersionPoint (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact58 branchAxiom1)
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  have _h100 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic77 _ _ _ _ _ _ («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact40 branchAxiom1) (fact41 branchAxiom1) (fact59 branchAxiom1)
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic8 (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) (fact60 branchAxiom1)
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(IndiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 (IndiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact51 branchAxiom1)
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic10 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (IndiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.StronglyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact29 branchAxiom1) (fact62 branchAxiom1)
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact63 branchAxiom1)
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact0 branchAxiom1) (fact3 branchAxiom1)
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact49 branchAxiom1)
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic21 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact41 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-totally-disconnected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact69 branchAxiom1)
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h125 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h124 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic27 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) h125 (fact41 branchAxiom1) (fact49 branchAxiom1)
  exact h124
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic138 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact27 branchAxiom1) (fact13 branchAxiom1) (fact12 branchAxiom1) (fact71 branchAxiom1)
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact72 branchAxiom1)
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) (T1Space TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact4 branchAxiom1) (fact67 branchAxiom1)
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic79 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact74 branchAxiom1)
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic80 _ _ _ _ _ («conditional_rule.wedge-discrete» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact66 branchAxiom1)
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic1 (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact77 branchAxiom1)
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic27 (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact78 branchAxiom1) (fact79 branchAxiom1)
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic82 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact80 branchAxiom1)
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic84 _ _ _ _ _ («conditional_rule.wedge-completely-metrizable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact82 branchAxiom1)
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic1 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact31 branchAxiom1)
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic1 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 (TopologyByExample.CountablyParacompactSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact36 branchAxiom1)
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.CountablyParacompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact86 branchAxiom1)
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic81 _ _ _ _ _ («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact85 branchAxiom1) (fact87 branchAxiom1)
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic84 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact55 branchAxiom1)
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic39 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (ParacompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1))) (fact78 branchAxiom1) (fact84 branchAxiom1)
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ParacompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (ParacompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space))) (fact12 branchAxiom1)
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic78 _ _ _ _ _ («conditional_rule.wedge-paracompact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) (fact2 branchAxiom1) (fact5 branchAxiom1) (fact90 branchAxiom1) (fact91 branchAxiom1)
end conditionalProof107
open conditionalProof107 in
theorem conditionalWitness107 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  ⟨(fact8 branchAxiom1), (fact9 branchAxiom1), (fact14 branchAxiom1), (fact21 branchAxiom1), (fact24 branchAxiom1), (fact26 branchAxiom1), (fact30 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact42 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact52 branchAxiom1), (fact54 branchAxiom1), (fact60 branchAxiom1), (fact61 branchAxiom1), (fact64 branchAxiom1), (fact65 branchAxiom1), (fact68 branchAxiom1), (fact70 branchAxiom1), (fact73 branchAxiom1), (fact75 branchAxiom1), (fact76 branchAxiom1), (fact81 branchAxiom1), (fact83 branchAxiom1), (fact88 branchAxiom1), (fact89 branchAxiom1), (fact92 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalConnectednessSeparationCovering06
