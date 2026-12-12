/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared00
import TopologyByExample.Slices.CompactHausdorff.WitnessShared01
import TopologyByExample.Slices.CompactHausdorff.WitnessShared02
import TopologyByExample.Slices.CompactHausdorff.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FiniteRealIntervalSums
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedExamples
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 15 for explicit study spaces.

The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and
Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev sp0 := TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))
private noncomputable abbrev sp1 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp2 := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)
private noncomputable abbrev sp3 := (TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)
private noncomputable abbrev sp4 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) × (Circle × Circle)
private noncomputable abbrev sp6 := (TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)
private noncomputable abbrev sp7 := (TopologyByExample.DoubleArrow) ⊕ (unitInterval)
private noncomputable abbrev sp8 := (Circle × Circle) ⊕ (Circle × Circle)
private noncomputable abbrev sp9 := unitInterval ⊕ unitInterval
private theorem fact0 : ¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic73 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact1 : ¬(Finite (sp2)) :=
  propLogic98 _ _ _ fact0 («conditional_rule.sum-finite» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact2 : ¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic73 _ _ _ Shared01.fact106 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact3 : ¬(Countable (sp2)) :=
  propLogic98 _ _ _ fact2 («conditional_rule.sum-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact4 : Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ≤ Cardinal.continuum :=
  propLogic118 _ _ _ Shared01.fact92 Shared00.fact255 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact5 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ fact4 Shared00.fact255 («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact6 : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact132 Shared00.fact296 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact7 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic100 _ _ _ fact6 Shared00.fact296 («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact8 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic73 _ _ _ Shared01.fact104 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact9 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic98 _ _ _ fact8 («conditional_rule.sum-metrizable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact10 : TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact102 Shared00.fact262 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact11 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic100 _ _ _ fact10 Shared00.fact262 («conditional_rule.sum-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact12 : ∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic118 _ _ _ Shared01.fact107 Shared00.fact263 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact13 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ fact12 Shared00.fact263 («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact14 : FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact112 Shared00.fact285 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact15 : FirstCountableTopology (sp2) :=
  propLogic100 _ _ _ fact14 Shared00.fact285 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact16 : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic5 _ _ Shared00.fact285 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)))
private theorem fact17 : FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact118 fact16 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact18 : FrechetUrysohnSpace (sp2) :=
  propLogic100 _ _ _ fact17 fact16 («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact19 : SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact120 Shared00.fact287 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact20 : SequentialSpace (sp2) :=
  propLogic100 _ _ _ fact19 Shared00.fact287 («conditional_rule.sum-sequential» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact21 : TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact109 Shared00.fact266 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact22 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic100 _ _ _ fact21 Shared00.fact266 («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact23 : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)))
private theorem fact24 : TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact127 fact23 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact25 : TopologyByExample.RadialSpace (sp2) :=
  propLogic100 _ _ _ fact24 fact23 («conditional_rule.sum-radial» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact26 : SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact129 Shared00.fact290 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact27 : SeqCompactSpace (sp2) :=
  propLogic100 _ _ _ fact26 Shared00.fact290 («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact28 : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic119 _ _ _ Shared01.fact122 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact29 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic105 _ _ _ fact28 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact30 : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic23 _ _ _ Shared00.fact293 Shared00.fact290 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Circle × Circle)))
private theorem fact31 : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic120 _ _ _ Shared01.fact101 fact30 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact32 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic103 _ _ _ fact31 fact30 («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact33 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic196 _ _ _ _ _ Shared03.fact38 Shared03.fact40 Shared03.fact43 Shared03.fact38 Shared03.fact40 Shared03.fact43 Shared03.fact69 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact34 : PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact126 fact33 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact35 : PerfectlyNormalSpace (sp2) :=
  propLogic100 _ _ _ fact34 fact33 («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact36 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic45 _ _ Shared03.fact39 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact37 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)))
private theorem fact38 : TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact124 fact37 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact39 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic100 _ _ _ fact38 fact37 («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact40 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact41 : CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact96 fact40 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact42 : CompletelyNormalSpace (sp2) :=
  propLogic100 _ _ _ fact41 fact40 («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact43 : TopologyByExample.HereditarilySeparableSpace (Circle × Circle) :=
  propLogic197 _ _ _ Shared03.fact70 Shared03.fact69 («conditional_rule.product-hereditarily-separable-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact44 : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact108 fact43 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact45 : TopologyByExample.HereditarilySeparableSpace (sp2) :=
  propLogic100 _ _ _ fact44 fact43 («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic73 _ _ _ Shared01.fact128 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact47 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic98 _ _ _ fact46 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact48 : ¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic67 _ _ _ Shared00.fact298 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic98 _ _ _ fact48 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact50 : ¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic73 _ _ _ Shared01.fact117 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact51 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic98 _ _ _ fact50 («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact52 : ¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic73 _ _ _ Shared01.fact116 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact53 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic98 _ _ _ fact52 («conditional_rule.sum-f-space» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact54 : CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact94 Shared00.fact256 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty Circle := by
  have h114 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h114
private theorem fact56 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h115 : Nonempty Circle := condition55
  have _h116 : Nonempty Circle := condition55
  propLogic198 _ _ _ Shared03.fact38 Shared03.fact49 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact57 : ¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared01.fact94 Shared00.fact256 fact56 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact58 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ fact54 Shared00.fact256 fact57 («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact59 : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic73 _ _ _ Shared01.fact113 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact60 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic98 _ _ _ fact59 («conditional_rule.sum-dyadic» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact61 : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic73 _ _ _ Shared01.fact114 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact62 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic98 _ _ _ fact61 («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact63 : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic73 _ _ _ Shared01.fact105 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact64 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic98 _ _ _ fact63 («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition65 : Nonempty TopologyByExample.DoubleArrow := by
  have h134 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition66 : Nonempty ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) := by
  have h135 : Nonempty TopologyByExample.DoubleArrow := condition65
  let : Nonempty TopologyByExample.DoubleArrow := h135
  have h133 : Nonempty ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) := inferInstance
  exact h133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67 : Nonempty (Circle × Circle) := by
  have h138 : Nonempty Circle := condition55
  let : Nonempty Circle := h138
  have h139 : Nonempty Circle := condition55
  let : Nonempty Circle := h139
  have h137 : Nonempty (Circle × Circle) := inferInstance
  exact h137
private theorem fact68 : ¬(PreconnectedSpace (sp2)) :=
  have _h136 : Nonempty ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) := condition66
  have _h140 : Nonempty (Circle × Circle) := condition67
  propLogic59 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact69 : CompactSpace (sp2) :=
  propLogic100 _ _ _ fact54 Shared00.fact256 («conditional_rule.sum-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact70 : T2Space ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic118 _ _ _ Shared01.fact98 Shared00.fact293 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact71 : T2Space (sp2) :=
  propLogic100 _ _ _ fact70 Shared00.fact293 («conditional_rule.sum-t2» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact72 : ¬(Finite (sp4)) :=
  propLogic98 _ _ _ Shared02.fact61 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact73 : ¬(Countable (sp4)) :=
  propLogic98 _ _ _ Shared02.fact52 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact74 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared02.fact46 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact75 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic98 _ _ _ Shared02.fact45 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact76 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact50 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact77 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact71 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact78 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared02.fact54 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact79 : ¬(FirstCountableTopology (sp4)) :=
  propLogic98 _ _ _ Shared02.fact53 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact80 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact66 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact81 : ¬(SequentialSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact65 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact82 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact55 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact83 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h172 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h171 : TopologyByExample.RadialSpace unitInterval := propLogic5 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) fact83 h172
    exact h171
private theorem fact85 : TopologyByExample.RadialSpace (sp4) :=
  propLogic100 _ _ _ Shared02.fact70 fact84 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact86 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
private theorem fact87 : CountablyCompactSpace unitInterval :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h178 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h175 : SeqCompactSpace unitInterval := propLogic38 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact83 fact87 h178
    exact h175
private theorem fact89 : SeqCompactSpace (sp4) :=
  propLogic100 _ _ _ Shared02.fact60 fact88 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact90 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic105 _ _ _ Shared02.fact67 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h185 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h184 : CompletelyNormalSpace unitInterval := propLogic6 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact83 h185
    exact h184
private theorem fact92 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic31 _ _ fact91 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)))
private theorem fact93 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic103 _ _ _ Shared02.fact48 fact92 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact94 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact69 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact95 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact49 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact96 : CompletelyNormalSpace (sp4) :=
  propLogic100 _ _ _ Shared02.fact47 fact91 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact97 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact68 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact98 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
private theorem fact99 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
private theorem fact100 : ¬(DiscreteTopology unitInterval) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
private theorem fact101 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic32 _ _ _ fact98 fact100 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
private theorem fact102 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic96 _ _ _ fact101 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact103 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
private theorem fact104 : T2Space unitInterval :=
  propLogic5 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
private theorem fact105 : T1Space unitInterval :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
private theorem fact106 : T0Space unitInterval :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
private theorem fact107 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
private theorem fact108 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
private theorem fact109 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
private theorem fact110 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic63 _ _ _ fact106 fact109 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic96 _ _ _ fact110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact112 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic98 _ _ _ Shared02.fact63 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact113 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact64 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h221 : (((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h220 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic147 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace unitInterval) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared02.fact42 fact86 Shared02.fact43 fact83 h221
    exact h220
private theorem fact115 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact57 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact116 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact117 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact51 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h229 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty unitInterval := by
  have h231 : Nonempty unitInterval := inferInstance
  exact h231
private theorem fact120 : ¬(PreconnectedSpace (sp4)) :=
  have _h230 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition118
  have _h232 : Nonempty unitInterval := condition119
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact121 : CompactSpace (sp4) :=
  propLogic100 _ _ _ Shared02.fact42 fact86 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact122 : T2Space (sp4) :=
  propLogic100 _ _ _ Shared02.fact44 fact104 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact123 : ¬(Finite (sp7)) :=
  propLogic98 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact124 : ¬(Countable (sp7)) :=
  propLogic98 _ _ _ Shared01.fact106 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact125 : FirstCountableTopology unitInterval :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
private theorem fact126 : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogic44 _ _ _ _ fact86 fact104 fact125 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (unitInterval)))
private theorem fact127 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared01.fact92 fact126 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact128 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem fact129 : SecondCountableTopology unitInterval :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem fact130 : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)))
private theorem fact131 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic100 _ _ _ Shared01.fact132 fact130 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact132 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic98 _ _ _ Shared01.fact104 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact133 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic199 _ _ fact99 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
private theorem fact134 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact102 fact133 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact135 : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (unitInterval)))
private theorem fact136 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ Shared01.fact107 fact135 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact137 : FirstCountableTopology (sp7) :=
  propLogic100 _ _ _ Shared01.fact112 fact125 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact138 : FrechetUrysohnSpace unitInterval :=
  propLogic5 _ _ fact125 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)))
private theorem fact139 : FrechetUrysohnSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact118 fact138 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact140 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem fact141 : SequentialSpace unitInterval :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (unitInterval)))
private theorem fact142 : SequentialSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact120 fact141 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact143 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (unitInterval)))
private theorem fact144 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact109 fact143 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact145 : TopologyByExample.RadialSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact127 fact84 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact146 : SeqCompactSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact129 fact88 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact147 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic105 _ _ _ Shared01.fact122 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact148 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic103 _ _ _ Shared01.fact101 fact92 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact149 : PerfectlyNormalSpace unitInterval :=
  propLogic5 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem fact150 : PerfectlyNormalSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact126 fact149 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact151 : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)))
private theorem fact152 : TopologyByExample.HereditarilyParacompactSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact124 fact151 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact153 : CompletelyNormalSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact96 fact91 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact154 : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)))
private theorem fact155 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact108 fact154 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact156 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic98 _ _ _ Shared01.fact128 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic96 _ _ _ fact110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact158 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic98 _ _ _ Shared01.fact117 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact159 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic98 _ _ _ Shared01.fact116 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h309 : (((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h308 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic147 (CompactSpace TopologyByExample.DoubleArrow) (CompactSpace unitInterval) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared01.fact94 fact86 Shared01.fact95 fact83 h309
    exact h308
private theorem fact161 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic98 _ _ _ Shared01.fact113 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact162 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic98 _ _ _ Shared01.fact114 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact163 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic98 _ _ _ Shared01.fact105 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact164 : ¬(PreconnectedSpace (sp7)) :=
  have _h317 : Nonempty TopologyByExample.DoubleArrow := condition65
  have _h318 : Nonempty unitInterval := condition119
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact165 : CompactSpace (sp7) :=
  propLogic100 _ _ _ Shared01.fact94 fact86 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact166 : T2Space (sp7) :=
  propLogic100 _ _ _ Shared01.fact98 fact104 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := by
  have h325 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  exact h325
private theorem fact168 : ¬(Finite (sp3)) :=
  have _h326 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h327 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared02.fact270 («conditional_rule.product-finite» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact169 : ¬(Countable (sp3)) :=
  have _h330 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h331 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared02.fact259 («conditional_rule.product-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact170 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic68 _ _ _ Shared02.fact245 Shared00.fact255 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem fact171 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic68 _ _ _ Shared02.fact280 Shared00.fact296 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact172 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h338 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h339 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared02.fact275 («conditional_rule.product-metrizable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact173 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h342 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared02.fact258 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact174 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h345 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared02.fact257 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact175 : ¬(FirstCountableTopology (sp3)) :=
  have _h348 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared02.fact252 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact176 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact246 Shared00.fact259 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact177 : FrechetUrysohnSpace (sp3) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp3)))
private theorem fact178 : SequentialSpace (sp3) :=
  propLogic200 _ _ _ _ _ _ _ _ _ Shared02.fact261 Shared00.fact256 Shared00.fact293 Shared00.fact285 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact179 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic70 _ _ _ _ _ _ _ Shared02.fact247 Shared02.fact249 Shared02.fact262 Shared00.fact266 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact180 : TopologyByExample.RadialSpace (sp3) :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact181 : SeqCompactSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact279 Shared00.fact290 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact182 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h363 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h364 : Nonempty (Circle × Circle) := condition67
  propLogic119 _ _ _ Shared02.fact273 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact183 : T2Space (sp3) :=
  propLogic68 _ _ _ Shared02.fact249 Shared00.fact293 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact184 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic23 _ _ _ fact183 fact181 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact185 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h371 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared02.fact277 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact186 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic166 _ _ _ _ _ _ _ _ _ Shared02.fact277 Shared00.fact292 Shared00.fact285 Shared00.fact270 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact187 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic1 _ _ _ fact183 fact186 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact188 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h378 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h379 : Nonempty (Circle × Circle) := condition67
  propLogic161 _ _ _ Shared02.fact274 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact189 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h382 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h383 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared02.fact264 («conditional_rule.product-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h386 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h387 : Nonempty (Circle × Circle) := condition67
  propLogic67 _ _ _ Shared00.fact298 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact191 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h390 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared02.fact269 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact192 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h393 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h394 : Nonempty (Circle × Circle) := condition67
  propLogic161 _ _ _ Shared02.fact271 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact193 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h397 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h398 : Nonempty (Circle × Circle) := condition67
  propLogic167 _ _ _ _ _ Shared02.fact247 Shared02.fact276 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact194 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h401 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h402 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared02.fact266 («conditional_rule.product-dyadic» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact195 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h405 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h406 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared02.fact267 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact196 : ¬(PreconnectedSpace (sp3)) :=
  have _h409 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  have _h410 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared02.fact255 («conditional_rule.product-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact197 : CompactSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact247 Shared00.fact256 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact198 : ¬(Finite (sp1)) :=
  propLogic98 _ _ _ Shared01.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact199 : ¬(Countable (sp1)) :=
  propLogic98 _ _ _ Shared01.fact150 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact200 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared01.fact140 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact201 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic98 _ _ _ Shared01.fact139 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact202 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact167 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact203 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact165 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact204 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared01.fact151 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact205 : ¬(FirstCountableTopology (sp1)) :=
  propLogic98 _ _ _ Shared01.fact161 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact206 : FrechetUrysohnSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact152 Shared02.fact260 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact207 : SequentialSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact153 Shared02.fact261 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact208 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact154 Shared02.fact262 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact209 : TopologyByExample.RadialSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact170 Shared02.fact278 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact210 : SeqCompactSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact171 Shared02.fact279 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact211 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic105 _ _ _ Shared01.fact164 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact212 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic103 _ _ _ Shared01.fact149 Shared02.fact256 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact213 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact169 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact214 : TopologyByExample.HereditarilyParacompactSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact142 Shared02.fact248 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact215 : CompletelyNormalSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact141 Shared02.fact250 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact216 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact166 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact217 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic96 _ _ _ Shared02.fact264 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact218 : ZeroDimensionalSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact145 Shared02.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact219 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic98 _ _ _ Shared01.fact160 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact220 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact159 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact221 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared01.fact137 Shared02.fact247 Shared01.fact168 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact222 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact157 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact223 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic96 _ _ _ Shared02.fact267 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact224 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact136 Shared02.fact246 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition225 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h469 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h469
private theorem fact226 : ¬(PreconnectedSpace (sp1)) :=
  have _h470 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h471 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition167
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact227 : CompactSpace (sp1) :=
  propLogic100 _ _ _ Shared01.fact137 Shared02.fact247 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact228 : T2Space (sp1) :=
  propLogic100 _ _ _ Shared01.fact138 Shared02.fact249 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact229 : ¬(Finite (sp5)) :=
  have _h478 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h479 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared01.fact158 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact230 : ¬(Countable (sp5)) :=
  have _h482 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h483 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared01.fact150 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact231 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h486 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h487 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared01.fact140 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact232 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  have _h490 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h491 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared01.fact139 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact233 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h494 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h495 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared01.fact167 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact234 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h498 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared01.fact165 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact235 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h501 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared01.fact151 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact236 : ¬(FirstCountableTopology (sp5)) :=
  have _h504 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared01.fact161 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact237 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic68 _ _ _ Shared01.fact136 Shared00.fact259 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact238 : FrechetUrysohnSpace (sp5) :=
  propLogic5 _ _ fact237 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)))
private theorem fact239 : SequentialSpace (sp5) :=
  propLogic200 _ _ _ _ _ _ _ _ _ Shared01.fact153 Shared00.fact256 Shared00.fact293 Shared00.fact285 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact240 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic70 _ _ _ _ _ _ _ Shared01.fact137 Shared01.fact138 Shared01.fact154 Shared00.fact266 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact241 : TopologyByExample.RadialSpace (sp5) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact242 : SeqCompactSpace (sp5) :=
  propLogic68 _ _ _ Shared01.fact171 Shared00.fact290 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact243 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h519 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h520 : Nonempty (Circle × Circle) := condition67
  propLogic119 _ _ _ Shared01.fact164 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact244 : T2Space (sp5) :=
  propLogic68 _ _ _ Shared01.fact138 Shared00.fact293 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact245 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic23 _ _ _ fact244 fact242 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact246 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h527 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared01.fact169 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact247 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic166 _ _ _ _ _ _ _ _ _ Shared01.fact169 Shared00.fact292 Shared00.fact285 Shared00.fact270 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact248 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic1 _ _ _ fact244 fact247 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)))
private theorem fact249 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h534 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h535 : Nonempty (Circle × Circle) := condition67
  propLogic161 _ _ _ Shared01.fact166 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact250 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h539 : Nonempty Circle := condition55
  have _h540 : Nonempty Circle := condition55
  propLogic54 _ _ Shared03.fact74 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact251 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h542 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h543 : Nonempty (Circle × Circle) := condition67
  propLogic67 _ _ _ fact250 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h546 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h547 : Nonempty (Circle × Circle) := condition67
  propLogic67 _ _ _ Shared00.fact298 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact253 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h550 : Nonempty (Circle × Circle) := condition67
  propLogic18 _ _ Shared01.fact160 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h553 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h554 : Nonempty (Circle × Circle) := condition67
  propLogic161 _ _ _ Shared01.fact159 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact255 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h557 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h558 : Nonempty (Circle × Circle) := condition67
  propLogic167 _ _ _ _ _ Shared01.fact137 Shared01.fact168 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact256 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h561 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h562 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared01.fact157 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact257 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic68 _ _ _ Shared01.fact135 Shared00.fact273 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(PreconnectedSpace (sp5)) :=
  have _h567 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h568 : Nonempty (Circle × Circle) := condition67
  propLogic73 _ _ _ Shared01.fact148 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact259 : CompactSpace (sp5) :=
  propLogic68 _ _ _ Shared01.fact137 Shared00.fact256 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(Finite (sp6)) :=
  propLogic73 _ _ _ Shared01.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(Countable (sp6)) :=
  propLogic73 _ _ _ Shared01.fact150 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic73 _ _ _ Shared01.fact140 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact263 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic73 _ _ _ Shared01.fact139 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact264 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic73 _ _ _ Shared01.fact167 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact265 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic73 _ _ _ Shared01.fact165 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact266 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic73 _ _ _ Shared01.fact151 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact267 : ¬(FirstCountableTopology (sp6)) :=
  propLogic73 _ _ _ Shared01.fact161 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact268 : FrechetUrysohnSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact152 fact16 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact269 : SequentialSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact153 Shared00.fact287 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact270 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact154 Shared00.fact266 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact271 : TopologyByExample.RadialSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact170 fact23 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact272 : SeqCompactSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact171 Shared00.fact290 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact273 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic119 _ _ _ Shared01.fact164 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact274 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic120 _ _ _ Shared01.fact149 fact30 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact275 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic73 _ _ _ Shared01.fact169 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact276 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact142 fact37 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact277 : CompletelyNormalSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact141 fact40 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact278 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic73 _ _ _ Shared01.fact166 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact279 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic67 _ _ _ fact250 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact280 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic67 _ _ _ Shared00.fact298 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact281 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic73 _ _ _ Shared01.fact160 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact282 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic73 _ _ _ Shared01.fact159 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact283 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared01.fact137 Shared00.fact256 Shared01.fact168 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact284 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic73 _ _ _ Shared01.fact157 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact285 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact135 Shared00.fact273 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact286 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact136 Shared00.fact259 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact287 : ¬(PreconnectedSpace (sp6)) :=
  have _h627 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  have _h628 : Nonempty (Circle × Circle) := condition67
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact288 : CompactSpace (sp6) :=
  propLogic118 _ _ _ Shared01.fact137 Shared00.fact256 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact289 : T2Space (sp6) :=
  propLogic118 _ _ _ Shared01.fact138 Shared00.fact293 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact290 : ¬(Finite (Circle × Circle)) :=
  have _h636 : Nonempty Circle := condition55
  have _h637 : Nonempty Circle := condition55
  propLogic54 _ _ Shared03.fact64 («conditional_rule.product-finite» (X := (Circle)) (Y := (Circle)))
private theorem fact291 : ¬(Finite (sp8)) :=
  propLogic183 _ _ fact290 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact292 : ¬(Countable (Circle × Circle)) :=
  have _h642 : Nonempty Circle := condition55
  have _h643 : Nonempty Circle := condition55
  propLogic54 _ _ Shared03.fact52 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact293 : ¬(Countable (sp8)) :=
  propLogic183 _ _ fact292 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact294 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic201 _ _ Shared00.fact255 Shared00.fact255 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact295 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic201 _ _ Shared00.fact296 Shared00.fact296 («conditional_rule.sum-weight-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact296 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic201 _ _ fact36 fact36 («conditional_rule.sum-metrizable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact297 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic201 _ _ Shared00.fact262 Shared00.fact262 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact298 : ∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic201 _ _ Shared00.fact263 Shared00.fact263 («conditional_rule.sum-countable-chain-condition» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact299 : FirstCountableTopology (sp8) :=
  propLogic201 _ _ Shared00.fact285 Shared00.fact285 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact300 : FrechetUrysohnSpace (sp8) :=
  propLogic201 _ _ fact16 fact16 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact301 : SequentialSpace (sp8) :=
  propLogic201 _ _ Shared00.fact287 Shared00.fact287 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact302 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic201 _ _ Shared00.fact266 Shared00.fact266 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact303 : TopologyByExample.RadialSpace (sp8) :=
  propLogic201 _ _ fact23 fact23 («conditional_rule.sum-radial» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact304 : SeqCompactSpace (sp8) :=
  propLogic201 _ _ Shared00.fact290 Shared00.fact290 («conditional_rule.sum-sequentially-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact305 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic185 _ _ Shared00.fact286 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact306 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic202 _ _ fact30 fact30 («conditional_rule.sum-contains-beta-nat» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact307 : PerfectlyNormalSpace (sp8) :=
  propLogic201 _ _ fact33 fact33 («conditional_rule.sum-perfectly-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact308 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic201 _ _ fact37 fact37 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact309 : CompletelyNormalSpace (sp8) :=
  propLogic201 _ _ fact40 fact40 («conditional_rule.sum-completely-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact310 : TopologyByExample.HereditarilySeparableSpace (sp8) :=
  propLogic201 _ _ fact43 fact43 («conditional_rule.sum-hereditarily-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact311 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic183 _ _ fact250 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact312 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic183 _ _ Shared00.fact298 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact313 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic183 _ _ Shared00.fact278 («conditional_rule.sum-extremally-disconnected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact314 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic183 _ _ Shared00.fact284 («conditional_rule.sum-f-space» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact315 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic203 _ _ _ Shared00.fact256 Shared00.fact256 fact56 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact316 : TopologyByExample.DyadicSpace (sp8) :=
  propLogic201 _ _ Shared00.fact272 Shared00.fact272 («conditional_rule.sum-dyadic» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact317 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic201 _ _ Shared00.fact273 Shared00.fact273 («conditional_rule.sum-eberlein-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact318 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic201 _ _ Shared00.fact259 Shared00.fact259 («conditional_rule.sum-corson-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact319 : ¬(PreconnectedSpace (sp8)) :=
  have _h697 : Nonempty (Circle × Circle) := condition67
  have _h698 : Nonempty (Circle × Circle) := condition67
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact320 : CompactSpace (sp8) :=
  propLogic201 _ _ Shared00.fact256 Shared00.fact256 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact321 : T2Space (sp8) :=
  propLogic201 _ _ Shared00.fact293 Shared00.fact293 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact322 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact323 : ¬(Finite (sp9)) :=
  propLogic54 _ _ fact322 («conditional_rule.sum-finite» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact324 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
private theorem fact325 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
private theorem fact326 : ¬(Subsingleton unitInterval) :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact327 : ¬(Countable unitInterval) :=
  propLogic12 _ _ _ fact324 fact326 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (unitInterval)))
private theorem fact328 : ¬(Countable (sp9)) :=
  propLogic54 _ _ fact327 («conditional_rule.sum-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact329 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic204 _ _ fact126 fact126 («conditional_rule.sum-cardinality-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact330 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic204 _ _ fact130 fact130 («conditional_rule.sum-weight-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact331 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic204 _ _ fact103 fact103 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact332 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic204 _ _ fact133 fact133 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact333 : ∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic204 _ _ fact135 fact135 («conditional_rule.sum-countable-chain-condition» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact334 : FirstCountableTopology (sp9) :=
  propLogic204 _ _ fact125 fact125 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact335 : FrechetUrysohnSpace (sp9) :=
  propLogic204 _ _ fact138 fact138 («conditional_rule.sum-frechet-urysohn» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact336 : SequentialSpace (sp9) :=
  propLogic204 _ _ fact141 fact141 («conditional_rule.sum-sequential» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact337 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic204 _ _ fact143 fact143 («conditional_rule.sum-countable-tightness» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact338 : TopologyByExample.RadialSpace (sp9) :=
  propLogic204 _ _ fact84 fact84 («conditional_rule.sum-radial» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact339 : SeqCompactSpace (sp9) :=
  propLogic204 _ _ fact88 fact88 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact340 : TopologyByExample.DyadicSpace unitInterval :=
  propLogic46 _ _ _ fact86 fact103 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)))
private theorem fact341 : TopologyByExample.HasNontrivialConvergentSequence unitInterval :=
  propLogic49 _ _ _ fact340 fact322 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (unitInterval)) (h2 := h2))
private theorem fact342 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic51 _ _ fact341 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact343 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic205 _ _ fact92 fact92 («conditional_rule.sum-contains-beta-nat» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact344 : PerfectlyNormalSpace (sp9) :=
  propLogic204 _ _ fact149 fact149 («conditional_rule.sum-perfectly-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact345 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic204 _ _ fact151 fact151 («conditional_rule.sum-hereditarily-paracompact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact346 : CompletelyNormalSpace (sp9) :=
  propLogic204 _ _ fact91 fact91 («conditional_rule.sum-completely-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact347 : TopologyByExample.HereditarilySeparableSpace (sp9) :=
  propLogic204 _ _ fact154 fact154 («conditional_rule.sum-hereditarily-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact348 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic54 _ _ fact101 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic54 _ _ fact110 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact350 : ¬(ExtremallyDisconnected unitInterval) :=
  propLogic33 _ _ _ fact104 fact109 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (unitInterval)))
private theorem fact351 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic54 _ _ fact350 («conditional_rule.sum-extremally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact352 : RegularSpace unitInterval :=
  propLogic5 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact353 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
private theorem fact354 : CompletelyRegularSpace unitInterval :=
  propLogic34 _ _ _ fact352 fact353 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
private theorem fact355 : ¬(TopologyByExample.FSpace unitInterval) :=
  propLogic28 _ _ _ _ fact354 fact104 fact341 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (unitInterval)))
private theorem fact356 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic54 _ _ fact355 («conditional_rule.sum-f-space» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h769 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h768 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic206 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) fact86 fact86 fact83 fact83 h769
    exact h768
private theorem fact358 : TopologyByExample.DyadicSpace (sp9) :=
  propLogic204 _ _ fact340 fact340 («conditional_rule.sum-dyadic» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact359 : TopologyByExample.EberleinCompactSpace unitInterval :=
  propLogic46 _ _ _ fact86 fact103 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (unitInterval)))
private theorem fact360 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic204 _ _ fact359 fact359 («conditional_rule.sum-eberlein-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact361 : TopologyByExample.CorsonCompactSpace unitInterval :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (unitInterval)))
private theorem fact362 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic204 _ _ fact361 fact361 («conditional_rule.sum-corson-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact363 : ¬(PreconnectedSpace (sp9)) :=
  have _h781 : Nonempty unitInterval := condition119
  have _h782 : Nonempty unitInterval := condition119
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact364 : CompactSpace (sp9) :=
  propLogic204 _ _ fact86 fact86 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact365 : T2Space (sp9) :=
  propLogic204 _ _ fact104 fact104 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact366 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) := TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
private theorem fact367 : ¬(SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact366 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact368 : ¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact367 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact369 : ¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact366 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact370 : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
private theorem fact371 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic0 _ _ fact370 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact372 : ¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 _ _ fact370 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact373 : ¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 _ _ fact372 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact374 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact373 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact375 : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
private theorem fact376 : T2Space TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic5 _ _ fact375 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact377 : CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact378 : WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact379 : RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic34 _ _ _ fact376 fact378 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact380 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ _ fact379 fact366 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact381 : ∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact382 : ¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic83 _ _ _ _ fact377 fact376 fact371 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact383 : ¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic13 _ _ _ _ _ fact377 fact376 fact381 fact371 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact384 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact370 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact385 : ¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact386 : ¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic13 _ _ _ _ _ fact377 fact376 fact381 fact371 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact387 : ¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact370 fact376 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact388 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic49 _ _ _ fact375 fact368 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact389 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic1 _ _ _ fact376 fact372 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact390 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact391 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic32 _ _ _ fact375 fact369 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact392 : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
private theorem fact393 : ¬(IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact367 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact394 : ¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic10 _ _ _ fact392 fact393 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact395 : ¬(DiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic32 _ _ _ fact381 fact369 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1))
private theorem fact396 : ¬(TotallyDisconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic10 _ _ _ fact392 fact395 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact397 : ¬(TotallySeparatedSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 _ _ fact396 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact398 : ¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic33 _ _ _ fact376 fact397 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact399 : TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic46 _ _ _ fact377 fact376 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact400 : CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic6 _ _ fact399 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact401 : ¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic28 _ _ _ _ fact400 fact376 fact388 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := by
  have h853 : (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TychonoffCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
  have h852 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) fact372 h853
  exact h852
private theorem fact403 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ _ fact381 fact374 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact404 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact405 : ¬(SecondCountableTopology (sp1)) :=
  propLogic98 _ _ _ Shared01.fact146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact406 : ¬(SecondCountableTopology (sp0)) :=
  propLogic48 _ _ fact405 («conditional_rule.uniform-cone-second-countable-reflection» (X := (sp1)))
private theorem fact407 : ¬(Finite (sp0)) :=
  propLogic3 _ _ fact406 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact408 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic56 _ _ fact203 («conditional_rule.uniform-cone-separable» (X := (sp1)))
private theorem fact409 : ¬(Countable (sp0)) :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact410 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic56 _ _ fact200 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (sp1)))
private theorem fact411 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic56 _ _ fact201 («conditional_rule.uniform-cone-weight-at-most-c» (X := (sp1)))
private theorem fact412 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic48 _ _ fact202 («conditional_rule.uniform-cone-metrizable-reflection» (X := (sp1)))
private theorem fact413 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic56 _ _ fact204 («conditional_rule.uniform-cone-countable-chain-condition» (X := (sp1)))
private theorem fact414 : ¬(FirstCountableTopology (sp0)) :=
  propLogic56 _ _ fact205 («conditional_rule.uniform-cone-first-countable» (X := (sp1)))
private theorem fact415 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic58 _ _ fact224 («conditional_rule.uniform-cone-corson-compact» (X := (sp1)))
private theorem fact416 : FrechetUrysohnSpace (sp0) :=
  propLogic5 _ _ fact415 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact417 : SequentialSpace (sp0) :=
  propLogic58 _ _ fact207 («conditional_rule.uniform-cone-sequential» (X := (sp1)))
private theorem fact418 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic90 _ _ _ _ fact227 fact228 fact208 («conditional_rule.uniform-cone-countable-tightness» (X := (sp1)))
private theorem fact419 : TopologyByExample.RadialSpace (sp0) :=
  propLogic5 _ _ fact416 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact420 : SeqCompactSpace (sp0) :=
  propLogic58 _ _ fact210 («conditional_rule.uniform-cone-sequentially-compact» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition421 : Nonempty (sp1) := by
  have h892 : Nonempty TopologyByExample.FortTwoToC.Space := condition225
  let : Nonempty TopologyByExample.FortTwoToC.Space := h892
  have h891 : Nonempty (sp1) := inferInstance
  exact h891
private theorem fact422 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h893 : Nonempty (sp1) := condition421
  propLogic16 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (sp1)))
private theorem fact423 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic56 _ _ fact212 («conditional_rule.uniform-cone-contains-beta-nat» (X := (sp1)))
private theorem fact424 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic56 _ _ fact213 («conditional_rule.uniform-cone-perfectly-normal» (X := (sp1)))
private theorem fact425 : T2Space (sp0) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (sp1)))
private theorem fact426 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic18 _ _ fact213 («conditional_rule.uniform-cone-not-completely-normal» (X := (sp1)))
private theorem fact427 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic1 _ _ _ fact425 fact426 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact428 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic56 _ _ fact216 («conditional_rule.uniform-cone-hereditarily-separable» (X := (sp1)))
private theorem fact429 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h908 : Nonempty (sp1) := condition421
  propLogic59 _ («conditional_rule.uniform-cone-not-scattered» (X := (sp1)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h911 : Nonempty (sp1) := condition421
  propLogic59 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (sp1)))
private theorem fact431 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h915 : Nonempty (sp1) := condition421
  propLogic59 _ («conditional_rule.uniform-cone-not-f-space» (X := (sp1)))
private theorem fact432 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp0)))
private theorem fact433 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic48 _ _ fact198 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (sp1)))
private theorem fact434 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic48 _ _ fact222 («conditional_rule.uniform-cone-dyadic-reflection» (X := (sp1)))
private theorem fact435 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic56 _ _ fact223 («conditional_rule.uniform-cone-eberlein-compact» (X := (sp1)))
private theorem fact436 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic16 _ («conditional_rule.uniform-cone-path-connected» (X := (sp1)))
private theorem fact437 : PreconnectedSpace (sp0) :=
  propLogic6 _ _ fact436 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact438 : CompactSpace (sp0) :=
  have _h929 : Nonempty (sp1) := condition421
  propLogic5 _ _ fact227 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (sp1)))
private theorem fact439 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
private theorem fact440 : PreconnectedSpace unitInterval :=
  propLogic6 _ _ fact439 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
-- 0011011111111101111000000000: sum(sum(double-arrow, torus), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(Finite (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(Countable (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (TopologicalSpace.SeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SequentialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), @OrderTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) := ⟨fact1, fact3, fact5, fact7, fact9, fact11, fact13, fact15, fact18, fact20, fact22, fact25, fact27, fact29, fact32, fact35, fact39, fact42, fact45, fact47, fact49, fact51, fact53, fact58, fact60, fact62, fact64, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) = (fun i ↦ (507884 : Nat).testBit i.val) :=
  Core.mk_realises 507884 (dec_false fact1) (dec_false fact3) (dec_true fact5) (dec_true fact7) (dec_false fact9) (dec_true fact11) (dec_true fact13) (dec_true fact15) (dec_true fact18) (dec_true fact20) (dec_true fact22) (dec_true fact25) (dec_true fact27) (dec_true fact29) (dec_false fact32) (dec_true fact35) (dec_true fact39) (dec_true fact42) (dec_true fact45) (dec_false fact47) (dec_false fact49) (dec_false fact51) (dec_false fact53) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (507884 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), inferInstance, ⟨fact69, fact71⟩, realises28⟩
-- 0000000000011100010000010000: sum(closed-ordinal-c-plus, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact85, fact89, fact90, fact93, fact94, fact95, fact96, fact97, fact102, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  Core.mk_realises 8534016 (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_true fact85) (dec_true fact89) (dec_true fact90) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact102) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), inferInstance, ⟨fact121, fact122⟩, realises81⟩
-- 0011011111111101111000010000: sum(double-arrow, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) := ⟨fact123, fact124, fact127, fact131, fact132, fact134, fact136, fact137, fact139, fact142, fact144, fact145, fact146, fact147, fact148, fact150, fact152, fact153, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  Core.mk_realises 8896492 (dec_false fact123) (dec_false fact124) (dec_true fact127) (dec_true fact131) (dec_false fact132) (dec_true fact134) (dec_true fact136) (dec_true fact137) (dec_true fact139) (dec_true fact142) (dec_true fact144) (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_false fact148) (dec_true fact150) (dec_true fact152) (dec_true fact153) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), inferInstance, ⟨fact165, fact166⟩, realises85⟩
-- 0011000011111100000000000010: product(todorcevic-corson-compact, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(Finite ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) := ⟨fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact177, fact178, fact179, fact180, fact181, fact182, fact184, fact185, fact187, fact186, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact176, fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  Core.mk_realises 67125004 (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact177) (dec_true fact178) (dec_true fact179) (dec_true fact180) (dec_true fact181) (dec_true fact182) (dec_false fact184) (dec_false fact185) (dec_false fact187) (dec_false fact186) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_true fact176) (dec_false fact196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), inferInstance, ⟨fact197, fact183⟩, realises98⟩
-- 0000000011111100110010000010: sum(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  Core.mk_realises 68370176 (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_true fact209) (dec_true fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_true fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact227, fact228⟩, realises106⟩
-- 0000000011111100000000000110: product(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) := ⟨fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact238, fact239, fact240, fact241, fact242, fact243, fact245, fact246, fact248, fact247, fact249, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact237, fact258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  Core.mk_realises 100679424 (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact238) (dec_true fact239) (dec_true fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_false fact245) (dec_false fact246) (dec_false fact248) (dec_false fact247) (dec_false fact249) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_true fact237) (dec_false fact258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), inferInstance, ⟨fact259, fact244⟩, realises109⟩
-- 0000000011111100110000000110: sum(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  Core.mk_realises 100876032 (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_true fact286) (dec_false fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact288, fact289⟩, realises112⟩
-- 0011111111111101111000001110: sum(torus, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(Finite ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk ((Circle × Circle) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.SeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set ((Circle × Circle) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Circle × Circle)), @OrderTopology ((Circle × Circle) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Circle × Circle)))) := ⟨fact291, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((Circle × Circle) ⊕ (Circle × Circle)) = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  Core.mk_realises 117948412 (dec_false fact291) (dec_false fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_false fact306) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Circle × Circle)), inferInstance, ⟨fact320, fact321⟩, realises125⟩
-- 0011111111111101111000011110: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(Finite (unitInterval ⊕ unitInterval))) ∧ (¬(Countable (unitInterval ⊕ unitInterval))) ∧ (Cardinal.mk (unitInterval ⊕ unitInterval) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval)) ∧ (∀ S : Set (Set (unitInterval ⊕ unitInterval)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (unitInterval ⊕ unitInterval)) ∧ (FrechetUrysohnSpace (unitInterval ⊕ unitInterval)) ∧ (SequentialSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountablyTightSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.RadialSpace (unitInterval ⊕ unitInterval)) ∧ (SeqCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ContainsBetaNat (unitInterval ⊕ unitInterval))) ∧ (PerfectlyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilyParacompactSpace (unitInterval ⊕ unitInterval)) ∧ (CompletelyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilySeparableSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ExtremallyDisconnected (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.EberleinCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CorsonCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) := ⟨fact323, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact351, fact356, fact357, fact358, fact360, fact362, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  Core.mk_realises 126337020 (dec_false fact323) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_true fact342) (dec_false fact343) (dec_true fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_false fact351) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_true fact360) (dec_true fact362) (dec_false fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨fact364, fact365⟩, realises126⟩
-- 0000001000000110000000001001: tychonoff-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) := ⟨fact368, fact369, fact371, fact366, fact374, fact380, fact381, fact382, fact383, fact385, fact384, fact386, fact387, fact388, fact370, fact373, fact389, fact372, fact390, fact391, fact394, fact398, fact401, fact402, fact375, fact403, fact404, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (TopologyByExample.TychonoffCubeTwoToC.Space) = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  Core.mk_realises 151019584 (dec_false fact368) (dec_false fact369) (dec_false fact371) (dec_false fact366) (dec_false fact374) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_false fact385) (dec_false fact384) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_true fact370) (dec_false fact373) (dec_false fact389) (dec_false fact372) (dec_false fact390) (dec_false fact391) (dec_false fact394) (dec_false fact398) (dec_false fact401) (dec_false fact402) (dec_true fact375) (dec_false fact403) (dec_false fact404) (dec_true fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TychonoffCubeTwoToC.Space), inferInstance, ⟨fact377, fact376⟩, realises165⟩
-- 0000000011111100000000000011: uniform-cone(sum(fort-two-to-c, todorcevic-corson-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact407, fact409, fact410, fact411, fact412, fact408, fact413, fact414, fact416, fact417, fact418, fact419, fact420, fact422, fact423, fact424, fact427, fact426, fact428, fact429, fact430, fact432, fact431, fact433, fact434, fact435, fact415, fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  Core.mk_realises 201342720 (dec_false fact407) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact408) (dec_false fact413) (dec_false fact414) (dec_true fact416) (dec_true fact417) (dec_true fact418) (dec_true fact419) (dec_true fact420) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact427) (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact432) (dec_false fact431) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact415) (dec_true fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), inferInstance, ⟨fact438, fact425⟩, realises167⟩
-- 0011111111111101111000011111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(Finite unitInterval)) ∧ (¬(Countable unitInterval)) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (TopologicalSpace.SeparableSpace unitInterval) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology unitInterval) ∧ (FrechetUrysohnSpace unitInterval) ∧ (SequentialSpace unitInterval) ∧ (TopologyByExample.CountablyTightSpace unitInterval) ∧ (TopologyByExample.RadialSpace unitInterval) ∧ (SeqCompactSpace unitInterval) ∧ (TopologyByExample.HasNontrivialConvergentSequence unitInterval) ∧ (¬(TopologyByExample.ContainsBetaNat unitInterval)) ∧ (PerfectlyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval) ∧ (CompletelyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(ExtremallyDisconnected unitInterval)) ∧ (¬(TopologyByExample.FSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace unitInterval) ∧ (TopologyByExample.EberleinCompactSpace unitInterval) ∧ (TopologyByExample.CorsonCompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) := ⟨fact322, fact327, fact126, fact130, fact103, fact133, fact135, fact125, fact138, fact141, fact143, fact84, fact88, fact341, fact92, fact149, fact151, fact91, fact154, fact101, fact110, fact350, fact355, fact83, fact340, fact359, fact361, fact440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (unitInterval) = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  Core.mk_realises 260554748 (dec_false fact322) (dec_false fact327) (dec_true fact126) (dec_true fact130) (dec_true fact103) (dec_true fact133) (dec_true fact135) (dec_true fact125) (dec_true fact138) (dec_true fact141) (dec_true fact143) (dec_true fact84) (dec_true fact88) (dec_true fact341) (dec_false fact92) (dec_true fact149) (dec_true fact151) (dec_true fact91) (dec_true fact154) (dec_false fact101) (dec_false fact110) (dec_false fact350) (dec_false fact355) (dec_true fact83) (dec_true fact340) (dec_true fact359) (dec_true fact361) (dec_true fact440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨fact86, fact104⟩, realises177⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
