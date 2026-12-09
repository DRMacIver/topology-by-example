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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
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
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
private theorem fact0 : ¬(Finite (sp2)) :=
  have _h2 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h3 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact81 («conditional_rule.product-finite» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact1 : ¬(Countable (sp2)) :=
  have _h6 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h7 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact84 («conditional_rule.product-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact2 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic20 _ _ _ Shared03.fact72 Shared00.fact72 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem fact3 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic20 _ _ _ Shared03.fact108 Shared00.fact94 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h14 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h15 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic96 _ _ _ Shared00.fact90 («conditional_rule.product-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have _h18 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic43 _ _ Shared00.fact86 («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h21 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic43 _ _ Shared00.fact78 («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact7 : FirstCountableTopology (sp2) :=
  propLogic20 _ _ _ Shared03.fact71 Shared00.fact71 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact8 : FrechetUrysohnSpace (sp2) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp2)))
private theorem fact9 : SequentialSpace (sp2) :=
  propLogic99 _ _ _ _ _ _ _ _ _ Shared03.fact68 Shared03.fact70 Shared03.fact71 Shared00.fact80 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact10 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic101 _ _ _ _ _ _ _ Shared03.fact68 Shared03.fact70 Shared03.fact90 Shared00.fact81 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact11 : TopologyByExample.RadialSpace (sp2) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)))
private theorem fact12 : SeqCompactSpace (sp2) :=
  propLogic20 _ _ _ Shared03.fact106 Shared00.fact93 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h36 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h37 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic106 _ _ _ Shared03.fact97 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact14 : T2Space (sp2) :=
  propLogic20 _ _ _ Shared03.fact70 Shared00.fact70 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact15 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic2 _ _ _ fact14 fact12 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)))
private theorem fact16 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h44 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic43 _ _ Shared00.fact91 («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic159 _ _ _ _ _ _ _ _ _ Shared00.fact91 Shared03.fact107 Shared03.fact71 Shared03.fact82 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact18 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic8 _ _ _ fact14 fact17 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact19 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h51 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h52 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic97 _ _ _ Shared00.fact87 («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact20 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h55 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h56 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact104 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact21 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h59 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h60 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic98 _ _ _ Shared03.fact109 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact22 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h63 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic43 _ _ Shared03.fact96 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact23 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h66 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h67 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic107 _ _ _ Shared03.fact98 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact24 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h70 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h71 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic108 _ _ _ _ _ Shared03.fact68 Shared03.fact101 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact25 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h74 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h75 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic96 _ _ _ Shared00.fact83 («conditional_rule.product-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact26 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h78 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h79 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic96 _ _ _ Shared00.fact84 («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact27 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic20 _ _ _ Shared03.fact80 Shared00.fact77 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact28 : ¬(PreconnectedSpace (sp2)) :=
  have _h84 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h85 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic96 _ _ _ Shared00.fact75 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact29 : CompactSpace (sp2) :=
  propLogic20 _ _ _ Shared03.fact68 Shared00.fact69 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact30 : ¬(Finite (sp3)) :=
  propLogic98 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact31 : ¬(Countable (sp3)) :=
  propLogic98 _ _ _ Shared03.fact84 («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact32 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared03.fact72 Shared00.fact72 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact33 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic100 _ _ _ Shared03.fact108 Shared00.fact94 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact34 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact90 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact35 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact86 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact36 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared00.fact78 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact37 : FirstCountableTopology (sp3) :=
  propLogic100 _ _ _ Shared03.fact71 Shared00.fact71 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact38 : FrechetUrysohnSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact99 Shared00.fact79 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact39 : SequentialSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact105 Shared00.fact80 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact40 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact90 Shared00.fact81 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact41 : TopologyByExample.RadialSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact103 Shared00.fact92 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact42 : SeqCompactSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact106 Shared00.fact93 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact43 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic106 _ _ _ Shared03.fact97 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact44 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic103 _ _ _ Shared03.fact78 Shared00.fact76 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact91 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact46 : TopologyByExample.HereditarilyParacompactSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact100 Shared00.fact73 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact47 : CompletelyNormalSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact74 Shared00.fact74 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact87 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact104 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact109 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact51 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic98 _ _ _ Shared03.fact96 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact52 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact98 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact53 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact68 Shared00.fact69 Shared03.fact101 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact54 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact83 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact55 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact84 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact56 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact80 Shared00.fact77 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact57 : ¬(PreconnectedSpace (sp3)) :=
  have _h144 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h145 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact58 : CompactSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact68 Shared00.fact69 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact59 : T2Space (sp3) :=
  propLogic100 _ _ _ Shared03.fact70 Shared00.fact70 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact60 : ¬(Finite (sp5)) :=
  have _h152 : Nonempty (ℕ → Bool) := inferInstance
  have _h153 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact61 : ¬(Countable (sp5)) :=
  have _h156 : Nonempty (ℕ → Bool) := inferInstance
  have _h157 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact62 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h160 : Nonempty (ℕ → Bool) := inferInstance
  have _h161 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic89 _ _ _ Shared00.fact129 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact63 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h164 : Nonempty (ℕ → Bool) := inferInstance
  have _h165 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact64 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h168 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic43 _ _ Shared02.fact113 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact65 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h171 : Nonempty (ℕ → Bool) := inferInstance
  have _h172 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic161 _ _ _ Shared02.fact115 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact66 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h175 : Nonempty (ℕ → Bool) := inferInstance
  have _h176 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact67 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic57 _ _ _ Shared02.fact105 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact68 : ¬(PreconnectedSpace (sp5)) :=
  have _h181 : Nonempty (ℕ → Bool) := inferInstance
  have _h182 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic67 _ _ _ Shared02.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact69 : ¬(Finite (sp7)) :=
  have _h185 : Nonempty (ℕ → Bool) := inferInstance
  have _h186 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact70 : ¬(Countable (sp7)) :=
  have _h189 : Nonempty (ℕ → Bool) := inferInstance
  have _h190 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact71 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h193 : Nonempty (ℕ → Bool) := inferInstance
  have _h194 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic89 _ _ _ Shared03.fact125 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact72 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h197 : Nonempty (ℕ → Bool) := inferInstance
  have _h198 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact73 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h201 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic43 _ _ Shared02.fact113 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact74 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h204 : Nonempty (ℕ → Bool) := inferInstance
  have _h205 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic161 _ _ _ Shared02.fact115 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact75 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h208 : Nonempty (ℕ → Bool) := inferInstance
  have _h209 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic89 _ _ _ Shared03.fact133 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact76 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic57 _ _ _ Shared02.fact105 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact77 : ¬(PreconnectedSpace (sp7)) :=
  have _h214 : Nonempty (ℕ → Bool) := inferInstance
  have _h215 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic67 _ _ _ Shared02.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact78 : ¬(Finite (sp6)) :=
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact79 : ¬(Countable (sp6)) :=
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact80 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared03.fact207 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact81 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic89 _ _ _ Shared03.fact206 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact82 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic89 _ _ _ Shared00.fact129 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact83 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic89 _ _ _ Shared03.fact253 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact84 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared03.fact240 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact85 : ¬(FirstCountableTopology (sp6)) :=
  propLogic89 _ _ _ Shared03.fact214 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact86 : FrechetUrysohnSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact118 Shared03.fact245 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact87 : SequentialSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact123 Shared03.fact246 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact88 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact244 Shared03.fact247 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact89 : TopologyByExample.RadialSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact121 Shared03.fact252 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact90 : SeqCompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact231 Shared03.fact233 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact92 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic121 _ _ _ Shared02.fact89 Shared01.fact339 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact93 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic89 _ _ _ Shared03.fact215 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact94 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact120 Shared03.fact267 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact95 : CompletelyNormalSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact81 Shared01.fact338 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact96 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic89 _ _ _ Shared03.fact254 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact98 : ZeroDimensionalSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact266 Shared03.fact269 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact99 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic67 _ _ _ Shared02.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact100 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic67 _ _ _ Shared02.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact101 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact211 Shared03.fact204 Shared03.fact256 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact102 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact105 Shared03.fact202 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact104 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact238 Shared03.fact203 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact105 : ¬(PreconnectedSpace (sp6)) :=
  have _h272 : Nonempty (ℕ → Bool) := inferInstance
  have _h273 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact106 : CompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact211 Shared03.fact204 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact107 : T2Space (sp6) :=
  propLogic119 _ _ _ Shared03.fact227 Shared03.fact205 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact108 : ¬(Finite (sp8)) :=
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact109 : ¬(Countable (sp8)) :=
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact110 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact76 Shared03.fact112 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact111 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic119 _ _ _ Shared02.fact131 Shared03.fact147 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact112 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact125 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact113 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact139 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact114 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared03.fact126 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact115 : ¬(FirstCountableTopology (sp8)) :=
  propLogic89 _ _ _ Shared03.fact124 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact116 : FrechetUrysohnSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact118 Shared03.fact128 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact117 : SequentialSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact123 Shared03.fact129 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact118 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact244 Shared03.fact130 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact119 : TopologyByExample.RadialSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact121 Shared03.fact143 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact120 : SeqCompactSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact231 Shared03.fact119 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact121 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact122 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic121 _ _ _ Shared02.fact89 Shared03.fact120 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact123 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact142 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact124 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact120 Shared03.fact127 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact125 : CompletelyNormalSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact81 Shared03.fact115 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact126 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact140 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact127 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact128 : ZeroDimensionalSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact266 Shared03.fact116 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact129 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic67 _ _ _ Shared02.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact130 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact131 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact211 Shared03.fact114 Shared03.fact141 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact132 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact133 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact133 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact105 Shared03.fact121 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact134 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact238 Shared03.fact122 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact135 : ¬(PreconnectedSpace (sp8)) :=
  have _h334 : Nonempty (ℕ → Bool) := inferInstance
  have _h335 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact136 : CompactSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact211 Shared03.fact114 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact137 : T2Space (sp8) :=
  propLogic119 _ _ _ Shared03.fact227 Shared03.fact118 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact138 : ¬(Finite (sp0)) :=
  have _h342 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h343 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic181 _ _ Shared00.fact121 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact139 : ¬(Countable (sp0)) :=
  have _h346 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h347 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic181 _ _ Shared00.fact114 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact140 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  have _h350 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h351 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic181 _ _ Shared03.fact207 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact141 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  have _h354 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h355 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic181 _ _ Shared03.fact206 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact142 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h358 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h359 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic181 _ _ Shared00.fact129 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact143 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h362 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic43 _ _ Shared03.fact253 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact144 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h365 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic43 _ _ Shared03.fact240 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact145 : ¬(FirstCountableTopology (sp0)) :=
  have _h368 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic43 _ _ Shared03.fact214 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact146 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic73 _ _ Shared03.fact203 Shared03.fact203 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact147 : FrechetUrysohnSpace (sp0) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact148 : SequentialSpace (sp0) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)))
private theorem fact149 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic182 _ _ _ _ Shared03.fact204 Shared03.fact205 Shared03.fact247 Shared03.fact247 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact150 : TopologyByExample.RadialSpace (sp0) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact151 : SeqCompactSpace (sp0) :=
  propLogic73 _ _ Shared03.fact233 Shared03.fact233 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact152 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h383 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h384 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic183 _ _ Shared00.fact124 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact153 : T2Space (sp0) :=
  propLogic73 _ _ Shared03.fact205 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact154 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic2 _ _ _ fact153 fact151 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact155 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h391 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic43 _ _ Shared03.fact215 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact156 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic74 _ _ _ _ _ Shared03.fact204 Shared00.fact131 Shared00.fact121 Shared03.fact215 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact157 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic8 _ _ _ fact153 fact156 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact158 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h398 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h399 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic184 _ _ Shared03.fact254 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact159 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic73 _ _ Shared03.fact232 Shared03.fact232 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact160 : ZeroDimensionalSpace (sp0) :=
  propLogic73 _ _ Shared03.fact269 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact161 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h406 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic43 _ _ Shared00.fact123 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact162 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h409 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h410 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic184 _ _ Shared00.fact125 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact163 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h413 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h414 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic75 _ _ _ Shared03.fact204 Shared03.fact256 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact164 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h417 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h418 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic181 _ _ Shared00.fact120 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact165 : TopologyByExample.EberleinCompactSpace (sp0) :=
  propLogic73 _ _ Shared03.fact202 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact166 : ¬(PreconnectedSpace (sp0)) :=
  have _h423 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h424 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic181 _ _ Shared00.fact109 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact167 : CompactSpace (sp0) :=
  propLogic73 _ _ Shared03.fact204 Shared03.fact204 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact168 : ¬(Finite (sp1)) :=
  have _h429 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h430 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic181 _ _ Shared03.fact134 («conditional_rule.product-finite» (X := (sp9)) (Y := (sp9)))
private theorem fact169 : ¬(Countable (sp1)) :=
  have _h433 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h434 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic181 _ _ Shared03.fact123 («conditional_rule.product-countable» (X := (sp9)) (Y := (sp9)))
private theorem fact170 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h437 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h438 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic181 _ _ Shared03.fact125 («conditional_rule.product-metrizable» (X := (sp9)) (Y := (sp9)))
private theorem fact171 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h441 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic43 _ _ Shared03.fact139 («conditional_rule.product-separable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact172 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h444 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic43 _ _ Shared03.fact126 («conditional_rule.product-countable-chain-condition-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact173 : ¬(FirstCountableTopology (sp1)) :=
  have _h447 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic43 _ _ Shared03.fact124 («conditional_rule.product-first-countable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact174 : SequentialSpace (sp1) :=
  propLogic1 _ _ Shared02.fact197 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp1)))
private theorem fact175 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic182 _ _ _ _ Shared03.fact114 Shared03.fact118 Shared03.fact130 Shared03.fact130 («conditional_rule.product-countable-tightness-compact-t2» (X := (sp9)) (Y := (sp9)))
private theorem fact176 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h454 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h455 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic183 _ _ Shared03.fact137 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (sp9)) (Y := (sp9)))
private theorem fact177 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h458 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic43 _ _ Shared03.fact142 («conditional_rule.product-perfectly-normal-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact178 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic8 _ _ _ Shared02.fact190 Shared02.fact189 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)))
private theorem fact179 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h463 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h464 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic184 _ _ Shared03.fact140 («conditional_rule.product-hereditarily-separable-factors» (X := (sp9)) (Y := (sp9)))
private theorem fact180 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h467 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic43 _ _ Shared03.fact136 («conditional_rule.product-extremally-disconnected-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact181 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h470 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h471 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic184 _ _ Shared03.fact138 («conditional_rule.product-f-space-factors» (X := (sp9)) (Y := (sp9)))
private theorem fact182 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h474 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h475 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic181 _ _ Shared03.fact133 («conditional_rule.product-dyadic» (X := (sp9)) (Y := (sp9)))
private theorem fact183 : TopologyByExample.EberleinCompactSpace (sp1) :=
  propLogic73 _ _ Shared03.fact121 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact184 : ¬(PreconnectedSpace (sp9)) :=
  propLogic24 _ _ _ Shared03.fact146 Shared03.fact132 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp9)))
private theorem fact185 : ¬(PreconnectedSpace (sp1)) :=
  have _h482 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h483 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic181 _ _ fact184 («conditional_rule.product-connected» (X := (sp9)) (Y := (sp9)))
private theorem fact186 : ¬(SecondCountableTopology (sp4)) :=
  propLogic79 _ _ Shared00.fact107 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact187 : ¬(Finite (sp4)) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact188 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic69 _ _ Shared03.fact253 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact189 : ¬(Countable (sp4)) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact190 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic79 _ _ Shared00.fact129 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact191 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic69 _ _ Shared03.fact240 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact192 : ¬(FirstCountableTopology (sp4)) :=
  propLogic69 _ _ Shared03.fact214 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact193 : SequentialSpace (sp4) :=
  propLogic58 _ _ Shared03.fact246 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact194 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic80 _ _ _ _ Shared03.fact204 Shared03.fact205 Shared03.fact247 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact195 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h504 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic41 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact196 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic69 _ _ Shared03.fact215 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact197 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic8 _ _ _ Shared01.fact347 Shared01.fact334 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)))
private theorem fact198 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic69 _ _ Shared03.fact254 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact199 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h513 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact200 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h516 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact201 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h520 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact202 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)))
private theorem fact203 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic79 _ _ Shared00.fact121 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact204 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic79 _ _ Shared00.fact120 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact205 : TopologyByExample.EberleinCompactSpace (sp4) :=
  propLogic58 _ _ Shared03.fact202 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)))
-- 0011000111111100000000000010: product(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (¬(Finite ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact15, fact16, fact18, fact17, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  Core.mk_realises 67125132 (dec_false fact0) (dec_false fact1) (dec_true fact2) (dec_true fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_true fact7) (dec_true fact8) (dec_true fact9) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_false fact15) (dec_false fact16) (dec_false fact18) (dec_false fact17) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_true fact27) (dec_false fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact29, fact14⟩, realises99⟩
-- 0011000111111100110000000010: sum(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(Finite ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  Core.mk_realises 67321740 (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_true fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true fact37) (dec_true fact38) (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_true fact46) (dec_true fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact58, fact59⟩, realises102⟩
-- 0000000011111100000010000110: product(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact60, fact61, Shared03.fact208, Shared03.fact264, fact62, Shared03.fact262, Shared03.fact241, Shared03.fact249, Shared03.fact250, Shared03.fact263, Shared03.fact248, Shared03.fact259, Shared03.fact234, fact63, Shared03.fact235, Shared03.fact258, Shared03.fact251, Shared03.fact226, Shared03.fact255, Shared03.fact261, Shared03.fact270, fact64, fact65, Shared03.fact257, fact66, fact67, Shared03.fact239, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  Core.mk_realises 101728000 (dec_false fact60) (dec_false fact61) (dec_false Shared03.fact208) (dec_false Shared03.fact264) (dec_false fact62) (dec_false Shared03.fact262) (dec_false Shared03.fact241) (dec_false Shared03.fact249) (dec_true Shared03.fact250) (dec_true Shared03.fact263) (dec_true Shared03.fact248) (dec_true Shared03.fact259) (dec_true Shared03.fact234) (dec_true fact63) (dec_false Shared03.fact235) (dec_false Shared03.fact258) (dec_false Shared03.fact251) (dec_false Shared03.fact226) (dec_false Shared03.fact255) (dec_false Shared03.fact261) (dec_true Shared03.fact270) (dec_false fact64) (dec_false fact65) (dec_false Shared03.fact257) (dec_false fact66) (dec_true fact67) (dec_true Shared03.fact239) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨Shared03.fact212, Shared03.fact228⟩, realises115⟩
-- 0011000011111100000010000110: product(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(Finite ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact69, fact70, Shared01.fact255, Shared01.fact318, fact71, Shared01.fact313, Shared01.fact292, Shared01.fact301, Shared01.fact302, Shared01.fact314, Shared01.fact300, Shared01.fact310, Shared01.fact282, fact72, Shared01.fact283, Shared01.fact309, Shared01.fact303, Shared01.fact274, Shared01.fact306, Shared01.fact312, Shared01.fact322, fact73, fact74, Shared01.fact308, fact75, fact76, Shared01.fact289, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  Core.mk_realises 101728012 (dec_false fact69) (dec_false fact70) (dec_true Shared01.fact255) (dec_true Shared01.fact318) (dec_false fact71) (dec_false Shared01.fact313) (dec_false Shared01.fact292) (dec_false Shared01.fact301) (dec_true Shared01.fact302) (dec_true Shared01.fact314) (dec_true Shared01.fact300) (dec_true Shared01.fact310) (dec_true Shared01.fact282) (dec_true fact72) (dec_false Shared01.fact283) (dec_false Shared01.fact309) (dec_false Shared01.fact303) (dec_false Shared01.fact274) (dec_false Shared01.fact306) (dec_false Shared01.fact312) (dec_true Shared01.fact322) (dec_false fact73) (dec_false fact74) (dec_false Shared01.fact308) (dec_false fact75) (dec_true fact76) (dec_true Shared01.fact289) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨Shared01.fact260, Shared01.fact277⟩, realises116⟩
-- 0000000011111100110010000110: sum(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  Core.mk_realises 101924608 (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_true fact87) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_true fact104) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact106, fact107⟩, realises118⟩
-- 0011000011111100110010000110: sum(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  Core.mk_realises 101924620 (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_true fact117) (dec_true fact118) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_true fact134) (dec_false fact135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact136, fact137⟩, realises119⟩
-- 0000000011111100000110000110: product(fort-two-to-c, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact147, fact148, fact149, fact150, fact151, fact152, fact154, fact155, fact157, fact156, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact146, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  Core.mk_realises 102252288 (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact147) (dec_true fact148) (dec_true fact149) (dec_true fact150) (dec_true fact151) (dec_true fact152) (dec_false fact154) (dec_false fact155) (dec_false fact157) (dec_false fact156) (dec_false fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_true fact146) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact167, fact153⟩, realises121⟩
-- 0011000011111100000110000110: product(fort-uncountable, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact168, fact169, Shared02.fact180, Shared02.fact206, fact170, fact171, fact172, fact173, Shared02.fact197, fact174, fact175, Shared02.fact201, Shared02.fact192, fact176, Shared02.fact193, fact177, fact178, Shared02.fact189, fact179, Shared02.fact204, Shared02.fact208, fact180, fact181, Shared02.fact200, fact182, fact183, Shared02.fact196, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  Core.mk_realises 102252300 (dec_false fact168) (dec_false fact169) (dec_true Shared02.fact180) (dec_true Shared02.fact206) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true Shared02.fact197) (dec_true fact174) (dec_true fact175) (dec_true Shared02.fact201) (dec_true Shared02.fact192) (dec_true fact176) (dec_false Shared02.fact193) (dec_false fact177) (dec_false fact178) (dec_false Shared02.fact189) (dec_false fact179) (dec_true Shared02.fact204) (dec_true Shared02.fact208) (dec_false fact180) (dec_false fact181) (dec_false Shared02.fact200) (dec_false fact182) (dec_true fact183) (dec_true Shared02.fact196) (dec_false fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨Shared02.fact182, Shared02.fact190⟩, realises122⟩
-- 0000000011111100110110000110: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) := ⟨Shared00.fact121, Shared00.fact114, Shared03.fact207, Shared03.fact206, Shared00.fact129, Shared03.fact253, Shared03.fact240, Shared03.fact214, Shared03.fact245, Shared03.fact246, Shared03.fact247, Shared03.fact252, Shared03.fact233, Shared00.fact124, Shared01.fact339, Shared03.fact215, Shared03.fact267, Shared01.fact338, Shared03.fact254, Shared03.fact232, Shared03.fact269, Shared00.fact123, Shared00.fact125, Shared03.fact256, Shared00.fact120, Shared03.fact202, Shared03.fact203, Shared00.fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  Core.mk_realises 102448896 (dec_false Shared00.fact121) (dec_false Shared00.fact114) (dec_false Shared03.fact207) (dec_false Shared03.fact206) (dec_false Shared00.fact129) (dec_false Shared03.fact253) (dec_false Shared03.fact240) (dec_false Shared03.fact214) (dec_true Shared03.fact245) (dec_true Shared03.fact246) (dec_true Shared03.fact247) (dec_true Shared03.fact252) (dec_true Shared03.fact233) (dec_true Shared00.fact124) (dec_false Shared01.fact339) (dec_false Shared03.fact215) (dec_true Shared03.fact267) (dec_true Shared01.fact338) (dec_false Shared03.fact254) (dec_true Shared03.fact232) (dec_true Shared03.fact269) (dec_false Shared00.fact123) (dec_false Shared00.fact125) (dec_false Shared03.fact256) (dec_false Shared00.fact120) (dec_true Shared03.fact202) (dec_true Shared03.fact203) (dec_false Shared00.fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, ⟨Shared03.fact204, Shared03.fact205⟩, realises123⟩
-- 0011000011111100110110000110: fort-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(Finite (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (OnePoint (WithDiscreteTopology ℝ)))) ∧ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) := ⟨Shared03.fact134, Shared03.fact123, Shared03.fact112, Shared03.fact147, Shared03.fact125, Shared03.fact139, Shared03.fact126, Shared03.fact124, Shared03.fact128, Shared03.fact129, Shared03.fact130, Shared03.fact143, Shared03.fact119, Shared03.fact137, Shared03.fact120, Shared03.fact142, Shared03.fact127, Shared03.fact115, Shared03.fact140, Shared03.fact144, Shared03.fact116, Shared03.fact136, Shared03.fact138, Shared03.fact141, Shared03.fact133, Shared03.fact121, Shared03.fact122, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (OnePoint (WithDiscreteTopology ℝ)) = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  Core.mk_realises 102448908 (dec_false Shared03.fact134) (dec_false Shared03.fact123) (dec_true Shared03.fact112) (dec_true Shared03.fact147) (dec_false Shared03.fact125) (dec_false Shared03.fact139) (dec_false Shared03.fact126) (dec_false Shared03.fact124) (dec_true Shared03.fact128) (dec_true Shared03.fact129) (dec_true Shared03.fact130) (dec_true Shared03.fact143) (dec_true Shared03.fact119) (dec_true Shared03.fact137) (dec_false Shared03.fact120) (dec_false Shared03.fact142) (dec_true Shared03.fact127) (dec_true Shared03.fact115) (dec_false Shared03.fact140) (dec_true Shared03.fact144) (dec_true Shared03.fact116) (dec_false Shared03.fact136) (dec_false Shared03.fact138) (dec_false Shared03.fact141) (dec_false Shared03.fact133) (dec_true Shared03.fact121) (dec_true Shared03.fact122) (dec_false fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  ⟨(OnePoint (WithDiscreteTopology ℝ)), inferInstance, ⟨Shared03.fact114, Shared03.fact118⟩, realises124⟩
-- 0000000011111100000000000111: uniform-cone(fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) := ⟨fact187, fact189, Shared01.fact329, Shared01.fact348, fact190, fact188, fact191, fact192, Shared01.fact342, fact193, fact194, Shared01.fact343, Shared01.fact346, fact195, Shared01.fact340, fact196, fact197, Shared01.fact334, fact198, fact199, fact200, fact202, fact201, fact203, fact204, fact205, Shared01.fact341, Shared01.fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  Core.mk_realises 234897152 (dec_false fact187) (dec_false fact189) (dec_false Shared01.fact329) (dec_false Shared01.fact348) (dec_false fact190) (dec_false fact188) (dec_false fact191) (dec_false fact192) (dec_true Shared01.fact342) (dec_true fact193) (dec_true fact194) (dec_true Shared01.fact343) (dec_true Shared01.fact346) (dec_true fact195) (dec_false Shared01.fact340) (dec_false fact196) (dec_false fact197) (dec_false Shared01.fact334) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact202) (dec_false fact201) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_true Shared01.fact341) (dec_true Shared01.fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨Shared01.fact330, Shared01.fact347⟩, realises170⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
