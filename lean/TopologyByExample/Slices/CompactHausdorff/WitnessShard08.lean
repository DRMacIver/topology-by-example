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
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp1 := (OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev sp2 := (Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev sp3 := (Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev sp4 := TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp6 := (ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp7 := (ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev sp8 := (ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev sp9 := OnePoint (WithDiscreteTopology ℝ)
private theorem fact0 : ¬(SecondCountableTopology (sp2)) :=
  have _h3 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic68 _ _ Shared02.fact106 («conditional_rule.product-second-countable-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact1 : ¬(Finite (sp2)) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact2 : ¬(Countable (sp2)) :=
  have _h7 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h8 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic62 _ _ _ Shared01.fact86 («conditional_rule.product-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact3 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic40 _ _ _ Shared01.fact75 Shared02.fact85 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem fact4 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic40 _ _ _ Shared01.fact112 Shared02.fact108 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h15 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h16 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic60 _ _ _ Shared02.fact103 («conditional_rule.product-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact6 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have _h19 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic68 _ _ Shared02.fact99 («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact7 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h22 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic68 _ _ Shared02.fact91 («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact8 : FirstCountableTopology (sp2) :=
  propLogic40 _ _ _ Shared01.fact74 Shared02.fact84 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact9 : FrechetUrysohnSpace (sp2) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp2)))
private theorem fact10 : SequentialSpace (sp2) :=
  propLogic63 _ _ _ _ _ _ _ _ _ Shared01.fact71 Shared01.fact73 Shared01.fact74 Shared02.fact93 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact11 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic65 _ _ _ _ _ _ _ Shared01.fact71 Shared01.fact73 Shared01.fact93 Shared02.fact94 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact12 : TopologyByExample.RadialSpace (sp2) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)))
private theorem fact13 : SeqCompactSpace (sp2) :=
  propLogic40 _ _ _ Shared01.fact110 Shared02.fact107 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact14 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h37 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h38 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic71 _ _ _ Shared01.fact100 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact15 : T2Space (sp2) :=
  propLogic40 _ _ _ Shared01.fact73 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact16 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic28 _ _ _ fact15 fact13 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)))
private theorem fact17 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h45 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic68 _ _ Shared02.fact104 («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact18 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic139 _ _ _ _ _ _ _ _ _ Shared02.fact104 Shared01.fact111 Shared01.fact74 Shared01.fact95 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact19 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic6 _ _ _ fact15 fact18 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact20 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h52 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h53 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic61 _ _ _ Shared02.fact100 («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h56 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h57 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic62 _ _ _ Shared01.fact107 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h60 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h61 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic62 _ _ _ Shared01.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact23 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h64 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic68 _ _ Shared01.fact99 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact24 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h67 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h68 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic72 _ _ _ Shared01.fact101 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact25 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h71 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h72 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic73 _ _ _ _ _ Shared01.fact71 Shared01.fact104 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact26 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h75 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h76 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic60 _ _ _ Shared02.fact96 («conditional_rule.product-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact27 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h79 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h80 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic60 _ _ _ Shared02.fact97 («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact28 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic40 _ _ _ Shared01.fact84 Shared02.fact90 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact29 : ¬(PreconnectedSpace (sp2)) :=
  have _h85 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h86 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic60 _ _ _ Shared02.fact88 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact30 : CompactSpace (sp2) :=
  propLogic40 _ _ _ Shared01.fact71 Shared02.fact82 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact31 : ¬(Finite (sp3)) :=
  propLogic62 _ _ _ Shared01.fact94 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact32 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic60 _ _ _ Shared02.fact99 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact33 : ¬(Countable (sp3)) :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact34 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic64 _ _ _ Shared01.fact75 Shared02.fact85 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact35 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic64 _ _ _ Shared01.fact112 Shared02.fact108 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact36 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic60 _ _ _ Shared02.fact103 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact37 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic60 _ _ _ Shared02.fact91 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact38 : FirstCountableTopology (sp3) :=
  propLogic64 _ _ _ Shared01.fact74 Shared02.fact84 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact39 : FrechetUrysohnSpace (sp3) :=
  propLogic64 _ _ _ Shared01.fact102 Shared02.fact92 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact40 : SequentialSpace (sp3) :=
  propLogic64 _ _ _ Shared01.fact109 Shared02.fact93 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact41 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic64 _ _ _ Shared01.fact93 Shared02.fact94 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact42 : TopologyByExample.RadialSpace (sp3) :=
  propLogic64 _ _ _ Shared01.fact106 Shared02.fact105 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact43 : SeqCompactSpace (sp3) :=
  propLogic64 _ _ _ Shared01.fact110 Shared02.fact107 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact44 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic71 _ _ _ Shared01.fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact45 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic67 _ _ _ Shared01.fact81 Shared02.fact89 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact46 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic60 _ _ _ Shared02.fact104 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact47 : TopologyByExample.HereditarilyParacompactSpace (sp3) :=
  propLogic64 _ _ _ Shared01.fact103 Shared02.fact86 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact48 : CompletelyNormalSpace (sp3) :=
  propLogic64 _ _ _ Shared01.fact77 Shared02.fact87 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact49 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic60 _ _ _ Shared02.fact100 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact50 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic62 _ _ _ Shared01.fact107 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact51 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic62 _ _ _ Shared01.fact113 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact52 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic62 _ _ _ Shared01.fact99 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact53 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic62 _ _ _ Shared01.fact101 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact54 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared01.fact71 Shared02.fact82 Shared01.fact104 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact55 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic60 _ _ _ Shared02.fact96 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact56 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic60 _ _ _ Shared02.fact97 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact57 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic64 _ _ _ Shared01.fact84 Shared02.fact90 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact58 : ¬(PreconnectedSpace (sp3)) :=
  have _h145 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h146 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact59 : CompactSpace (sp3) :=
  propLogic64 _ _ _ Shared01.fact71 Shared02.fact82 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact60 : T2Space (sp3) :=
  propLogic64 _ _ _ Shared01.fact73 Shared02.fact83 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact61 : ¬(SecondCountableTopology (sp5)) :=
  have _h154 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact126 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact62 : ¬(Finite (sp5)) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact63 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact64 : ¬(Countable (sp5)) :=
  have _h158 : Nonempty (ℕ → Bool) := inferInstance
  have _h159 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic89 _ _ _ fact63 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact65 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h162 : Nonempty (ℕ → Bool) := inferInstance
  have _h163 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic94 _ _ _ Shared01.fact119 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact66 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  have _h166 : Nonempty (ℕ → Bool) := inferInstance
  have _h167 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic94 _ _ _ Shared01.fact118 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h170 : Nonempty (ℕ → Bool) := inferInstance
  have _h171 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic94 _ _ _ Shared01.fact148 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact68 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h174 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact132 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact69 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h177 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact135 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact70 : ¬(FirstCountableTopology (sp5)) :=
  have _h180 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact145 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact71 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic5 _ _ Shared00.fact78 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact72 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic141 _ _ _ fact71 Shared01.fact115 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact73 : FrechetUrysohnSpace (sp5) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)))
private theorem fact74 : CompactSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact70 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact75 : T2Space (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact90 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact76 : FirstCountableTopology (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact85 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact77 : SequentialSpace (sp5) :=
  propLogic158 _ _ _ _ _ _ _ _ _ fact74 fact75 fact76 Shared01.fact136 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact78 : SecondCountableTopology (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact84 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact79 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact80 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact81 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic159 _ _ _ _ _ _ _ fact74 fact75 fact80 Shared01.fact137 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact82 : TopologyByExample.RadialSpace (sp5) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact83 : SeqCompactSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact89 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact84 : SeqCompactSpace (sp5) :=
  propLogic141 _ _ _ fact83 Shared01.fact134 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact85 : ¬(Finite (ℕ → Bool)) :=
  propLogic8 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact86 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic31 _ _ _ fact83 fact85 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact87 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h215 : Nonempty (ℕ → Bool) := inferInstance
  have _h216 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic96 _ _ _ fact86 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact88 : T2Space (sp5) :=
  propLogic141 _ _ _ fact75 Shared01.fact117 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact89 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic28 _ _ _ fact88 fact84 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact90 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h223 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact149 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : T1Space (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact91 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact92 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic82 _ _ Shared00.fact74 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact93 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic83 _ _ _ _ _ _ _ _ _ Shared01.fact149 fact91 fact76 fact92 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact94 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic6 _ _ _ fact88 fact93 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)))
private theorem fact95 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h234 : Nonempty (ℕ → Bool) := inferInstance
  have _h235 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic143 _ _ _ Shared01.fact146 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact96 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic82 _ _ Shared00.fact74 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h240 : Nonempty (ℕ → Bool) := inferInstance
  have _h241 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic89 _ _ _ fact96 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact98 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact72 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact99 : ZeroDimensionalSpace (sp5) :=
  propLogic141 _ _ _ fact98 Shared01.fact124 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact100 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic30 _ _ _ fact83 fact85 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact101 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic17 _ _ _ fact75 fact100 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact102 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h252 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic68 _ _ fact101 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact73 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact104 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic18 _ _ _ _ fact103 fact75 fact86 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact105 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h259 : Nonempty (ℕ → Bool) := inferInstance
  have _h260 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic144 _ _ _ fact104 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact106 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h263 : Nonempty (ℕ → Bool) := inferInstance
  have _h264 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic150 _ _ _ _ _ Shared01.fact116 Shared01.fact147 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact107 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h267 : Nonempty (ℕ → Bool) := inferInstance
  have _h268 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic94 _ _ _ Shared01.fact139 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact108 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic5 _ _ Shared00.fact77 (fun _ ↦ «conditional_rule.countable-power-eberlein-compact» (X := (Bool)))
private theorem fact109 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic141 _ _ _ fact108 Shared01.fact114 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact110 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic88 _ _ Shared00.fact75 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact111 : ¬(PreconnectedSpace (sp5)) :=
  have _h277 : Nonempty (ℕ → Bool) := inferInstance
  have _h278 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic89 _ _ _ fact110 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact112 : CompactSpace (sp5) :=
  propLogic141 _ _ _ fact74 Shared01.fact116 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact113 : ¬(SecondCountableTopology (sp9)) :=
  propLogic8 _ _ Shared00.fact106 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp9)))
private theorem fact114 : ¬(SecondCountableTopology (sp7)) :=
  have _h286 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ fact113 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact115 : ¬(Finite (sp7)) :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact116 : ¬(Countable (sp7)) :=
  have _h290 : Nonempty (ℕ → Bool) := inferInstance
  have _h291 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic89 _ _ _ fact63 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact117 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact118 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact117 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact119 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic141 _ _ _ fact118 Shared00.fact96 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp9)) (h1 := h1) (h2 := h2))
private theorem fact120 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic5 _ _ Shared00.fact93 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact121 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic141 _ _ _ fact120 Shared00.fact129 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact122 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h302 : Nonempty (ℕ → Bool) := inferInstance
  have _h303 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic94 _ _ _ Shared00.fact107 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact123 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  have _h306 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared00.fact121 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact124 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h309 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared00.fact108 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact125 : ¬(FirstCountableTopology (sp7)) :=
  have _h312 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared00.fact106 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact126 : TopologyByExample.CorsonCompactSpace (sp7) :=
  propLogic141 _ _ _ fact71 Shared00.fact105 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact127 : FrechetUrysohnSpace (sp7) :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp7)))
private theorem fact128 : SequentialSpace (sp7) :=
  propLogic158 _ _ _ _ _ _ _ _ _ fact74 fact75 fact76 Shared00.fact111 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact129 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic159 _ _ _ _ _ _ _ fact74 fact75 fact80 Shared00.fact112 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact130 : TopologyByExample.RadialSpace (sp7) :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact131 : SeqCompactSpace (sp7) :=
  propLogic141 _ _ _ fact83 Shared00.fact102 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact132 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h327 : Nonempty (ℕ → Bool) := inferInstance
  have _h328 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic96 _ _ _ fact86 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact133 : T2Space (sp7) :=
  propLogic141 _ _ _ fact75 Shared00.fact101 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact134 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic28 _ _ _ fact133 fact131 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7)))
private theorem fact135 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h335 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared00.fact124 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact136 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic83 _ _ _ _ _ _ _ _ _ Shared00.fact124 fact91 fact76 fact92 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact137 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic6 _ _ _ fact133 fact136 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact138 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h342 : Nonempty (ℕ → Bool) := inferInstance
  have _h343 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic143 _ _ _ Shared00.fact122 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h346 : Nonempty (ℕ → Bool) := inferInstance
  have _h347 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic89 _ _ _ fact96 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact140 : ZeroDimensionalSpace (sp7) :=
  propLogic141 _ _ _ fact98 Shared00.fact99 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact141 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h352 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic68 _ _ fact101 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact142 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h355 : Nonempty (ℕ → Bool) := inferInstance
  have _h356 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic144 _ _ _ fact104 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact143 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h359 : Nonempty (ℕ → Bool) := inferInstance
  have _h360 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic150 _ _ _ _ _ Shared00.fact97 Shared00.fact123 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact144 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h363 : Nonempty (ℕ → Bool) := inferInstance
  have _h364 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic94 _ _ _ Shared00.fact115 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact145 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic141 _ _ _ fact108 Shared00.fact104 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact146 : ¬(PreconnectedSpace (sp7)) :=
  have _h369 : Nonempty (ℕ → Bool) := inferInstance
  have _h370 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic89 _ _ _ fact110 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact147 : CompactSpace (sp7) :=
  propLogic141 _ _ _ fact74 Shared00.fact97 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact148 : ¬(Finite (sp6)) :=
  propLogic89 _ _ _ fact85 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact149 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact132 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact150 : ¬(Countable (sp6)) :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact151 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic94 _ _ _ Shared01.fact119 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact152 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic94 _ _ _ Shared01.fact118 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact153 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact148 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact154 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ Shared01.fact135 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact155 : ¬(FirstCountableTopology (sp6)) :=
  propLogic94 _ _ _ Shared01.fact145 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact156 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic5 _ _ fact76 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
private theorem fact157 : FrechetUrysohnSpace (sp6) :=
  propLogic90 _ _ _ fact156 Shared01.fact130 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact158 : SequentialSpace (ℕ → Bool) :=
  propLogic5 _ _ fact156 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
private theorem fact159 : SequentialSpace (sp6) :=
  propLogic90 _ _ _ fact158 Shared01.fact136 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact160 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic90 _ _ _ fact80 Shared01.fact137 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact161 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h402 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h401 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic5 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact161 h402
    exact h401
private theorem fact163 : TopologyByExample.RadialSpace (sp6) :=
  propLogic90 _ _ _ fact162 Shared01.fact131 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact164 : SeqCompactSpace (sp6) :=
  propLogic90 _ _ _ fact83 Shared01.fact134 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact165 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic96 _ _ _ fact86 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h411 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h410 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact161 h411
    exact h410
private theorem fact167 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic15 _ _ fact166 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact168 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic97 _ _ _ fact167 Shared01.fact129 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact169 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact149 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact170 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact76 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact171 : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)))
private theorem fact172 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic90 _ _ _ fact171 Shared01.fact120 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact173 : CompletelyNormalSpace (sp6) :=
  propLogic90 _ _ _ fact166 Shared01.fact121 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact174 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact146 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact175 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic89 _ _ _ fact96 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact176 : ZeroDimensionalSpace (sp6) :=
  propLogic90 _ _ _ fact98 Shared01.fact124 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact177 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic89 _ _ _ fact101 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact178 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic89 _ _ _ fact104 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact179 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ fact74 Shared01.fact116 Shared01.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact180 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact139 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact181 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic90 _ _ _ fact108 Shared01.fact114 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact182 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic90 _ _ _ fact71 Shared01.fact115 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact183 : ¬(PreconnectedSpace (sp6)) :=
  have _h443 : Nonempty (ℕ → Bool) := inferInstance
  have _h444 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact184 : CompactSpace (sp6) :=
  propLogic90 _ _ _ fact74 Shared01.fact116 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact185 : T2Space (sp6) :=
  propLogic90 _ _ _ fact75 Shared01.fact117 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact186 : ¬(Finite (sp8)) :=
  propLogic89 _ _ _ fact85 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact187 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic94 _ _ _ Shared00.fact121 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact188 : ¬(Countable (sp8)) :=
  propLogic3 _ _ fact187 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp8)))
private theorem fact189 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ fact118 Shared00.fact96 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact190 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic90 _ _ _ fact120 Shared00.fact129 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact191 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic94 _ _ _ Shared00.fact107 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact192 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ Shared00.fact108 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact193 : ¬(FirstCountableTopology (sp8)) :=
  propLogic94 _ _ _ Shared00.fact106 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact194 : FrechetUrysohnSpace (sp8) :=
  propLogic90 _ _ _ fact156 Shared00.fact110 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact195 : SequentialSpace (sp8) :=
  propLogic90 _ _ _ fact158 Shared00.fact111 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact196 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic90 _ _ _ fact80 Shared00.fact112 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact197 : TopologyByExample.RadialSpace (sp8) :=
  propLogic90 _ _ _ fact162 Shared00.fact125 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact198 : SeqCompactSpace (sp8) :=
  propLogic90 _ _ _ fact83 Shared00.fact102 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact199 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic96 _ _ _ fact86 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact200 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic97 _ _ _ fact167 Shared00.fact103 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact201 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic94 _ _ _ Shared00.fact124 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact202 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic90 _ _ _ fact171 Shared00.fact109 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact203 : CompletelyNormalSpace (sp8) :=
  propLogic90 _ _ _ fact166 Shared00.fact98 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact204 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic94 _ _ _ Shared00.fact122 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact205 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic89 _ _ _ fact96 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact206 : ZeroDimensionalSpace (sp8) :=
  propLogic90 _ _ _ fact98 Shared00.fact99 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact207 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic89 _ _ _ fact101 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact208 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic89 _ _ _ fact104 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact209 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ fact74 Shared00.fact97 Shared00.fact123 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact210 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic94 _ _ _ Shared00.fact115 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact211 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic90 _ _ _ fact108 Shared00.fact104 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact212 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic90 _ _ _ fact71 Shared00.fact105 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact213 : ¬(PreconnectedSpace (sp8)) :=
  have _h505 : Nonempty (ℕ → Bool) := inferInstance
  have _h506 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact214 : CompactSpace (sp8) :=
  propLogic90 _ _ _ fact74 Shared00.fact97 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact215 : T2Space (sp8) :=
  propLogic90 _ _ _ fact75 Shared00.fact101 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact216 : ¬(SecondCountableTopology (sp0)) :=
  have _h514 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic68 _ _ Shared01.fact126 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact217 : ¬(Finite (sp0)) :=
  propLogic3 _ _ fact216 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact218 : ¬(Countable (sp0)) :=
  have _h518 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h519 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic168 _ _ Shared01.fact133 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact219 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  have _h522 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h523 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic168 _ _ Shared01.fact119 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact220 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  have _h526 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h527 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic168 _ _ Shared01.fact118 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact221 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h530 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h531 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic168 _ _ Shared01.fact148 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact222 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h534 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic68 _ _ Shared01.fact132 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact223 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h537 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic68 _ _ Shared01.fact135 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact224 : ¬(FirstCountableTopology (sp0)) :=
  have _h540 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic68 _ _ Shared01.fact145 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact225 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic169 _ _ Shared01.fact115 Shared01.fact115 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact226 : FrechetUrysohnSpace (sp0) :=
  propLogic5 _ _ fact225 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact227 : SequentialSpace (sp0) :=
  propLogic5 _ _ fact226 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)))
private theorem fact228 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic170 _ _ _ _ Shared01.fact116 Shared01.fact117 Shared01.fact137 Shared01.fact137 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact229 : TopologyByExample.RadialSpace (sp0) :=
  propLogic5 _ _ fact226 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact230 : SeqCompactSpace (sp0) :=
  propLogic169 _ _ Shared01.fact134 Shared01.fact134 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact231 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h555 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h556 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic171 _ _ Shared01.fact143 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact232 : T2Space (sp0) :=
  propLogic169 _ _ Shared01.fact117 Shared01.fact117 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact233 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic28 _ _ _ fact232 fact230 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact234 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h563 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic68 _ _ Shared01.fact149 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact235 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic172 _ _ _ _ _ Shared01.fact116 Shared01.fact150 Shared01.fact140 Shared01.fact149 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact236 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic6 _ _ _ fact232 fact235 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact237 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h570 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h571 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic173 _ _ Shared01.fact146 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact238 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic169 _ _ Shared01.fact123 Shared01.fact123 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact239 : ZeroDimensionalSpace (sp0) :=
  propLogic169 _ _ Shared01.fact124 Shared01.fact124 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact240 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h578 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic68 _ _ Shared01.fact142 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact241 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h581 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h582 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic173 _ _ Shared01.fact144 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact242 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h585 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h586 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic174 _ _ _ Shared01.fact116 Shared01.fact147 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact243 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h589 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h590 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic168 _ _ Shared01.fact139 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact244 : TopologyByExample.EberleinCompactSpace (sp0) :=
  propLogic169 _ _ Shared01.fact114 Shared01.fact114 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact245 : ¬(PreconnectedSpace (sp0)) :=
  have _h595 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h596 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic168 _ _ Shared01.fact128 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact246 : CompactSpace (sp0) :=
  propLogic169 _ _ Shared01.fact116 Shared01.fact116 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact247 : ¬(SecondCountableTopology (sp1)) :=
  have _h602 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic68 _ _ fact113 («conditional_rule.product-second-countable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact248 : ¬(Finite (sp1)) :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact249 : ¬(Cardinal.mk (sp9) < Cardinal.continuum) :=
  propLogic4 _ _ Shared00.fact95 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (sp9)) (h1 := h1))
private theorem fact250 : ¬(Countable (sp9)) :=
  propLogic8 _ _ fact249 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (sp9)))
private theorem fact251 : ¬(Countable (sp1)) :=
  have _h610 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h611 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic168 _ _ fact250 («conditional_rule.product-countable» (X := (sp9)) (Y := (sp9)))
private theorem fact252 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic169 _ _ Shared00.fact96 Shared00.fact96 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (sp9)) (Y := (sp9)) (h1 := h1) (h2 := h2))
private theorem fact253 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic169 _ _ Shared00.fact129 Shared00.fact129 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact254 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h618 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h619 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic168 _ _ Shared00.fact107 («conditional_rule.product-metrizable» (X := (sp9)) (Y := (sp9)))
private theorem fact255 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h622 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic68 _ _ Shared00.fact121 («conditional_rule.product-separable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact256 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h625 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic68 _ _ Shared00.fact108 («conditional_rule.product-countable-chain-condition-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact257 : ¬(FirstCountableTopology (sp1)) :=
  have _h628 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic68 _ _ Shared00.fact106 («conditional_rule.product-first-countable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact258 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic169 _ _ Shared00.fact105 Shared00.fact105 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact259 : FrechetUrysohnSpace (sp1) :=
  propLogic5 _ _ fact258 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp1)))
private theorem fact260 : SequentialSpace (sp1) :=
  propLogic5 _ _ fact259 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp1)))
private theorem fact261 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic170 _ _ _ _ Shared00.fact97 Shared00.fact101 Shared00.fact112 Shared00.fact112 («conditional_rule.product-countable-tightness-compact-t2» (X := (sp9)) (Y := (sp9)))
private theorem fact262 : TopologyByExample.RadialSpace (sp1) :=
  propLogic5 _ _ fact259 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact263 : SeqCompactSpace (sp1) :=
  propLogic169 _ _ Shared00.fact102 Shared00.fact102 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (sp9)) (Y := (sp9)))
private theorem fact264 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h643 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h644 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic171 _ _ Shared00.fact119 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (sp9)) (Y := (sp9)))
private theorem fact265 : T2Space (sp1) :=
  propLogic169 _ _ Shared00.fact101 Shared00.fact101 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact266 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic28 _ _ _ fact265 fact263 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact267 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h651 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic68 _ _ Shared00.fact124 («conditional_rule.product-perfectly-normal-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact268 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic172 _ _ _ _ _ Shared00.fact97 Shared00.fact127 Shared00.fact116 Shared00.fact124 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (sp9)) (Y := (sp9)))
private theorem fact269 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic6 _ _ _ fact265 fact268 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)))
private theorem fact270 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h658 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h659 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic173 _ _ Shared00.fact122 («conditional_rule.product-hereditarily-separable-factors» (X := (sp9)) (Y := (sp9)))
private theorem fact271 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic169 _ _ Shared00.fact126 Shared00.fact126 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact272 : ZeroDimensionalSpace (sp1) :=
  propLogic169 _ _ Shared00.fact99 Shared00.fact99 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact273 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h666 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic68 _ _ Shared00.fact118 («conditional_rule.product-extremally-disconnected-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact274 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h669 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h670 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic173 _ _ Shared00.fact120 («conditional_rule.product-f-space-factors» (X := (sp9)) (Y := (sp9)))
private theorem fact275 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h673 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h674 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic174 _ _ _ Shared00.fact97 Shared00.fact123 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp9)) (Y := (sp9)))
private theorem fact276 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h677 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h678 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic168 _ _ Shared00.fact115 («conditional_rule.product-dyadic» (X := (sp9)) (Y := (sp9)))
private theorem fact277 : TopologyByExample.EberleinCompactSpace (sp1) :=
  propLogic169 _ _ Shared00.fact104 Shared00.fact104 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact278 : ¬(PreconnectedSpace (sp9)) :=
  propLogic17 _ _ _ Shared00.fact128 Shared00.fact114 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp9)))
private theorem fact279 : ¬(PreconnectedSpace (sp1)) :=
  have _h685 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h686 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic168 _ _ fact278 («conditional_rule.product-connected» (X := (sp9)) (Y := (sp9)))
private theorem fact280 : CompactSpace (sp1) :=
  propLogic169 _ _ Shared00.fact97 Shared00.fact97 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact281 : ¬(SecondCountableTopology (sp4)) :=
  propLogic74 _ _ Shared01.fact126 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact282 : ¬(Finite (sp4)) :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact283 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic88 _ _ Shared01.fact132 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact284 : ¬(Countable (sp4)) :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact285 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic88 _ _ Shared01.fact119 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact286 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic88 _ _ Shared01.fact118 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact287 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic74 _ _ Shared01.fact148 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact288 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ Shared01.fact135 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact289 : ¬(FirstCountableTopology (sp4)) :=
  propLogic88 _ _ Shared01.fact145 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact290 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic78 _ _ Shared01.fact115 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact291 : FrechetUrysohnSpace (sp4) :=
  propLogic5 _ _ fact290 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp4)))
private theorem fact292 : SequentialSpace (sp4) :=
  propLogic78 _ _ Shared01.fact136 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact293 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic154 _ _ _ _ Shared01.fact116 Shared01.fact117 Shared01.fact137 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact294 : TopologyByExample.RadialSpace (sp4) :=
  propLogic5 _ _ fact291 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact295 : SeqCompactSpace (sp4) :=
  propLogic78 _ _ Shared01.fact134 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact296 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h721 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic91 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact297 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic88 _ _ Shared01.fact129 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact298 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic88 _ _ Shared01.fact149 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact299 : T2Space (sp4) :=
  propLogic5 _ _ Shared01.fact117 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact300 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic68 _ _ Shared01.fact149 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact301 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic6 _ _ _ fact299 fact300 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)))
private theorem fact302 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic88 _ _ Shared01.fact146 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact303 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h736 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact304 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h739 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact305 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h743 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact306 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic3 _ _ fact305 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)))
private theorem fact307 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic74 _ _ Shared01.fact140 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact308 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic8 _ _ fact288 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp4)))
private theorem fact309 : TopologyByExample.EberleinCompactSpace (sp4) :=
  propLogic78 _ _ Shared01.fact114 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact310 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact311 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact312 : CompactSpace (sp4) :=
  have _h757 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic5 _ _ Shared01.fact116 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)))
-- 0011000111111100000000000010: product(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(Finite ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact16, fact17, fact19, fact18, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  Core.mk_realises 67125132 (dec_false fact1) (dec_false fact2) (dec_true fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact8) (dec_true fact9) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_true fact14) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact18) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact30, fact15⟩, realises98⟩
-- 0011000111111100110000000010: sum(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(Finite ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact31, fact33, fact34, fact35, fact36, fact32, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  Core.mk_realises 67321740 (dec_false fact31) (dec_false fact33) (dec_true fact34) (dec_true fact35) (dec_false fact36) (dec_false fact32) (dec_false fact37) (dec_true fact38) (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_true fact57) (dec_false fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact59, fact60⟩, realises101⟩
-- 0000000011111100000010000110: product(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact62, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact73, fact77, fact81, fact82, fact84, fact87, fact89, fact90, fact94, fact93, fact95, fact97, fact99, fact102, fact105, fact106, fact107, fact109, fact72, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  Core.mk_realises 101728000 (dec_false fact62) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact73) (dec_true fact77) (dec_true fact81) (dec_true fact82) (dec_true fact84) (dec_true fact87) (dec_false fact89) (dec_false fact90) (dec_false fact94) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_true fact99) (dec_false fact102) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_true fact109) (dec_true fact72) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact112, fact88⟩, realises114⟩
-- 0011000011111100000010000110: product(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(Finite ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact115, fact116, fact119, fact121, fact122, fact123, fact124, fact125, fact127, fact128, fact129, fact130, fact131, fact132, fact134, fact135, fact137, fact136, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact126, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  Core.mk_realises 101728012 (dec_false fact115) (dec_false fact116) (dec_true fact119) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact127) (dec_true fact128) (dec_true fact129) (dec_true fact130) (dec_true fact131) (dec_true fact132) (dec_false fact134) (dec_false fact135) (dec_false fact137) (dec_false fact136) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact126) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact147, fact133⟩, realises115⟩
-- 0000000011111100110010000110: sum(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact148, fact150, fact151, fact152, fact153, fact149, fact154, fact155, fact157, fact159, fact160, fact163, fact164, fact165, fact168, fact169, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  Core.mk_realises 101924608 (dec_false fact148) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact149) (dec_false fact154) (dec_false fact155) (dec_true fact157) (dec_true fact159) (dec_true fact160) (dec_true fact163) (dec_true fact164) (dec_true fact165) (dec_false fact168) (dec_false fact169) (dec_true fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_true fact182) (dec_false fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact184, fact185⟩, realises117⟩
-- 0011000011111100110010000110: sum(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact186, fact188, fact189, fact190, fact191, fact187, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  Core.mk_realises 101924620 (dec_false fact186) (dec_false fact188) (dec_true fact189) (dec_true fact190) (dec_false fact191) (dec_false fact187) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_true fact212) (dec_false fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact214, fact215⟩, realises118⟩
-- 0000000011111100000110000110: product(fort-two-to-c, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact226, fact227, fact228, fact229, fact230, fact231, fact233, fact234, fact236, fact235, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact225, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  Core.mk_realises 102252288 (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_true fact230) (dec_true fact231) (dec_false fact233) (dec_false fact234) (dec_false fact236) (dec_false fact235) (dec_false fact237) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true fact225) (dec_false fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact246, fact232⟩, realises120⟩
-- 0011000011111100000110000110: product(fort-uncountable, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact248, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact259, fact260, fact261, fact262, fact263, fact264, fact266, fact267, fact269, fact268, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact258, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  Core.mk_realises 102252300 (dec_false fact248) (dec_false fact251) (dec_true fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_false fact266) (dec_false fact267) (dec_false fact269) (dec_false fact268) (dec_false fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_true fact258) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact280, fact265⟩, realises121⟩
-- 0000000011111100110110000110: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) := ⟨Shared01.fact140, Shared01.fact133, Shared01.fact119, Shared01.fact118, Shared01.fact148, Shared01.fact132, Shared01.fact135, Shared01.fact145, Shared01.fact130, Shared01.fact136, Shared01.fact137, Shared01.fact131, Shared01.fact134, Shared01.fact143, Shared01.fact129, Shared01.fact149, Shared01.fact120, Shared01.fact121, Shared01.fact146, Shared01.fact123, Shared01.fact124, Shared01.fact142, Shared01.fact144, Shared01.fact147, Shared01.fact139, Shared01.fact114, Shared01.fact115, Shared01.fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  Core.mk_realises 102448896 (dec_false Shared01.fact140) (dec_false Shared01.fact133) (dec_false Shared01.fact119) (dec_false Shared01.fact118) (dec_false Shared01.fact148) (dec_false Shared01.fact132) (dec_false Shared01.fact135) (dec_false Shared01.fact145) (dec_true Shared01.fact130) (dec_true Shared01.fact136) (dec_true Shared01.fact137) (dec_true Shared01.fact131) (dec_true Shared01.fact134) (dec_true Shared01.fact143) (dec_false Shared01.fact129) (dec_false Shared01.fact149) (dec_true Shared01.fact120) (dec_true Shared01.fact121) (dec_false Shared01.fact146) (dec_true Shared01.fact123) (dec_true Shared01.fact124) (dec_false Shared01.fact142) (dec_false Shared01.fact144) (dec_false Shared01.fact147) (dec_false Shared01.fact139) (dec_true Shared01.fact114) (dec_true Shared01.fact115) (dec_false Shared01.fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, ⟨Shared01.fact116, Shared01.fact117⟩, realises122⟩
-- 0011000011111100110110000110: fort-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(Finite (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (OnePoint (WithDiscreteTopology ℝ)))) ∧ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) := ⟨Shared00.fact116, fact250, Shared00.fact96, Shared00.fact129, Shared00.fact107, Shared00.fact121, Shared00.fact108, Shared00.fact106, Shared00.fact110, Shared00.fact111, Shared00.fact112, Shared00.fact125, Shared00.fact102, Shared00.fact119, Shared00.fact103, Shared00.fact124, Shared00.fact109, Shared00.fact98, Shared00.fact122, Shared00.fact126, Shared00.fact99, Shared00.fact118, Shared00.fact120, Shared00.fact123, Shared00.fact115, Shared00.fact104, Shared00.fact105, fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (OnePoint (WithDiscreteTopology ℝ)) = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  Core.mk_realises 102448908 (dec_false Shared00.fact116) (dec_false fact250) (dec_true Shared00.fact96) (dec_true Shared00.fact129) (dec_false Shared00.fact107) (dec_false Shared00.fact121) (dec_false Shared00.fact108) (dec_false Shared00.fact106) (dec_true Shared00.fact110) (dec_true Shared00.fact111) (dec_true Shared00.fact112) (dec_true Shared00.fact125) (dec_true Shared00.fact102) (dec_true Shared00.fact119) (dec_false Shared00.fact103) (dec_false Shared00.fact124) (dec_true Shared00.fact109) (dec_true Shared00.fact98) (dec_false Shared00.fact122) (dec_true Shared00.fact126) (dec_true Shared00.fact99) (dec_false Shared00.fact118) (dec_false Shared00.fact120) (dec_false Shared00.fact123) (dec_false Shared00.fact115) (dec_true Shared00.fact104) (dec_true Shared00.fact105) (dec_false fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  ⟨(OnePoint (WithDiscreteTopology ℝ)), inferInstance, ⟨Shared00.fact97, Shared00.fact101⟩, realises123⟩
-- 0000000011111100000000000111: uniform-cone(fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) := ⟨fact282, fact284, fact285, fact286, fact287, fact283, fact288, fact289, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact301, fact300, fact302, fact303, fact304, fact306, fact305, fact307, fact308, fact309, fact290, fact311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  Core.mk_realises 234897152 (dec_false fact282) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact283) (dec_false fact288) (dec_false fact289) (dec_true fact291) (dec_true fact292) (dec_true fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact301) (dec_false fact300) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact306) (dec_false fact305) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_true fact290) (dec_true fact311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact312, fact299⟩, realises167⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
