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
private theorem fact0 : ¬(SecondCountableTopology (sp4)) :=
  propLogic47 _ _ Shared00.fact69 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1 : ¬(Finite (sp4)) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact2 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic58 _ _ Shared03.fact286 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic47 _ _ Shared00.fact91 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic58 _ _ Shared03.fact276 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6 : ¬(FirstCountableTopology (sp4)) :=
  propLogic58 _ _ Shared03.fact267 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7 : SequentialSpace (sp4) :=
  propLogic54 _ _ Shared03.fact279 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact8 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic78 _ _ _ _ Shared03.fact260 Shared03.fact261 Shared03.fact280 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact9 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h20 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic57 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact10 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic58 _ _ Shared03.fact268 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact11 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic1 _ _ _ Shared03.fact355 Shared03.fact345 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)))
private theorem fact12 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic58 _ _ Shared03.fact287 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h29 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic103 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact14 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h32 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic103 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h36 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic103 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)))
private theorem fact17 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic47 _ _ Shared00.fact83 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic47 _ _ Shared00.fact82 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact19 : TopologyByExample.EberleinCompactSpace (sp4) :=
  propLogic54 _ _ Shared03.fact258 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(SecondCountableTopology (sp5)) :=
  have _h47 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact69 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact21 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact22 : ¬(Countable (sp5)) :=
  have _h51 : Nonempty (ℕ → Bool) := inferInstance
  have _h52 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic92 _ _ _ Shared03.fact60 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h55 : Nonempty (ℕ → Bool) := inferInstance
  have _h56 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic87 _ _ _ Shared00.fact91 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact24 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h59 : Nonempty (ℕ → Bool) := inferInstance
  have _h60 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic114 _ _ _ Shared03.fact80 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact25 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h63 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ _ Shared03.fact79 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h66 : Nonempty (ℕ → Bool) := inferInstance
  have _h67 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic159 _ _ _ Shared03.fact81 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h70 : Nonempty (ℕ → Bool) := inferInstance
  have _h71 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic87 _ _ _ Shared00.fact82 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact71 Shared03.fact258 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : ¬(PreconnectedSpace (sp5)) :=
  have _h76 : Nonempty (ℕ → Bool) := inferInstance
  have _h77 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic92 _ _ _ Shared03.fact54 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact30 : ¬(SecondCountableTopology (sp0)) :=
  have _h81 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ _ Shared00.fact69 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact31 : ¬(Finite (sp0)) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact32 : ¬(Countable (sp0)) :=
  have _h85 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h86 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic180 _ _ Shared00.fact76 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact33 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  have _h89 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h90 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic180 _ _ Shared03.fact263 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  have _h93 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h94 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic180 _ _ Shared03.fact262 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact35 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h97 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h98 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic180 _ _ Shared00.fact91 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h101 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ _ Shared03.fact286 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h104 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ _ Shared03.fact276 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact38 : ¬(FirstCountableTopology (sp0)) :=
  have _h107 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ _ Shared03.fact267 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact39 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic74 _ _ Shared03.fact259 Shared03.fact259 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : FrechetUrysohnSpace (sp0) :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact41 : SequentialSpace (sp0) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)))
private theorem fact42 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic181 _ _ _ _ Shared03.fact260 Shared03.fact261 Shared03.fact280 Shared03.fact280 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact43 : TopologyByExample.RadialSpace (sp0) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact44 : SeqCompactSpace (sp0) :=
  propLogic74 _ _ Shared03.fact272 Shared03.fact272 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h122 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h123 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic182 _ _ Shared00.fact86 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : T2Space (sp0) :=
  propLogic74 _ _ Shared03.fact261 Shared03.fact261 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact47 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic28 _ _ _ fact46 fact44 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact48 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h130 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ _ Shared03.fact268 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic75 _ _ _ _ _ Shared03.fact260 Shared00.fact93 Shared00.fact83 Shared03.fact268 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact50 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic1 _ _ _ fact46 fact49 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact51 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h137 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h138 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic183 _ _ Shared03.fact287 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact52 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic74 _ _ Shared03.fact271 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact53 : ZeroDimensionalSpace (sp0) :=
  propLogic74 _ _ Shared03.fact299 Shared03.fact299 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact54 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h145 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ _ Shared00.fact85 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h148 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h149 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic183 _ _ Shared00.fact87 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact56 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h152 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h153 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic76 _ _ _ Shared03.fact260 Shared03.fact289 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact57 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h156 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h157 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic180 _ _ Shared00.fact82 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact58 : TopologyByExample.EberleinCompactSpace (sp0) :=
  propLogic74 _ _ Shared03.fact258 Shared03.fact258 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact59 : ¬(PreconnectedSpace (sp0)) :=
  have _h162 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h163 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic180 _ _ Shared00.fact71 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact60 : CompactSpace (sp0) :=
  propLogic74 _ _ Shared03.fact260 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact61 : ¬(Finite (sp6)) :=
  propLogic92 _ _ _ Shared03.fact77 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact62 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic87 _ _ _ Shared03.fact286 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact63 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact64 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ Shared03.fact263 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact65 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic87 _ _ _ Shared03.fact262 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact66 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic87 _ _ _ Shared00.fact91 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact67 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared03.fact276 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact68 : ¬(FirstCountableTopology (sp6)) :=
  propLogic87 _ _ _ Shared03.fact267 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact69 : FrechetUrysohnSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact84 Shared03.fact278 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact70 : SequentialSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact89 Shared03.fact279 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact71 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact67 Shared03.fact280 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact72 : TopologyByExample.RadialSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact87 Shared03.fact285 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact73 : SeqCompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact76 Shared03.fact272 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact74 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic114 _ _ _ Shared03.fact80 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact75 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic115 _ _ _ Shared03.fact55 Shared03.fact349 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact76 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic87 _ _ _ Shared03.fact268 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact77 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact86 Shared03.fact297 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact78 : CompletelyNormalSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact47 Shared03.fact348 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact79 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic87 _ _ _ Shared03.fact287 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact88 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact81 : ZeroDimensionalSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact98 Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact82 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic92 _ _ _ Shared03.fact79 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact83 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact81 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact84 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared03.fact45 Shared03.fact260 Shared03.fact289 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact85 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic87 _ _ _ Shared00.fact82 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact86 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact71 Shared03.fact258 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact87 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact59 Shared03.fact259 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact88 : ¬(PreconnectedSpace (sp6)) :=
  have _h222 : Nonempty (ℕ → Bool) := inferInstance
  have _h223 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact89 : CompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact45 Shared03.fact260 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact90 : T2Space (sp6) :=
  propLogic113 _ _ _ Shared03.fact73 Shared03.fact261 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : ¬(SecondCountableTopology (sp9)) :=
  propLogic4 _ _ Shared03.fact307 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp9)))
private theorem fact92 : ¬(SecondCountableTopology (sp7)) :=
  have _h233 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact91 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact93 : ¬(Finite (sp7)) :=
  propLogic5 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact94 : ¬(Countable (sp7)) :=
  have _h237 : Nonempty (ℕ → Bool) := inferInstance
  have _h238 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic92 _ _ _ Shared03.fact60 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact95 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h241 : Nonempty (ℕ → Bool) := inferInstance
  have _h242 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic87 _ _ _ Shared03.fact318 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact96 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h245 : Nonempty (ℕ → Bool) := inferInstance
  have _h246 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic114 _ _ _ Shared03.fact80 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact97 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h249 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic70 _ _ Shared03.fact79 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact98 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h252 : Nonempty (ℕ → Bool) := inferInstance
  have _h253 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic159 _ _ _ Shared03.fact81 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact99 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h256 : Nonempty (ℕ → Bool) := inferInstance
  have _h257 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic87 _ _ _ Shared00.fact116 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact100 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic55 _ _ _ Shared03.fact71 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact101 : ¬(PreconnectedSpace (sp7)) :=
  have _h262 : Nonempty (ℕ → Bool) := inferInstance
  have _h263 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic92 _ _ _ Shared03.fact54 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact102 : ¬(SecondCountableTopology (sp1)) :=
  have _h267 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic70 _ _ fact91 («conditional_rule.product-second-countable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact103 : ¬(Finite (sp1)) :=
  propLogic5 _ _ fact102 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact104 : ¬(Cardinal.mk (sp9) < Cardinal.continuum) :=
  propLogic2 _ _ Shared03.fact301 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (sp9)) (h1 := h1))
private theorem fact105 : ¬(Countable (sp9)) :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (sp9)))
private theorem fact106 : ¬(Countable (sp1)) :=
  have _h275 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h276 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic180 _ _ fact105 («conditional_rule.product-countable» (X := (sp9)) (Y := (sp9)))
private theorem fact107 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h279 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h280 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic180 _ _ Shared03.fact318 («conditional_rule.product-metrizable» (X := (sp9)) (Y := (sp9)))
private theorem fact108 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h283 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic70 _ _ Shared03.fact329 («conditional_rule.product-separable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact109 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h286 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic70 _ _ Shared03.fact319 («conditional_rule.product-countable-chain-condition-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact110 : ¬(FirstCountableTopology (sp1)) :=
  have _h289 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic70 _ _ Shared03.fact307 («conditional_rule.product-first-countable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact111 : SequentialSpace (sp1) :=
  propLogic3 _ _ Shared02.fact235 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp1)))
private theorem fact112 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic181 _ _ _ _ Shared03.fact304 Shared03.fact310 Shared03.fact324 Shared03.fact324 («conditional_rule.product-countable-tightness-compact-t2» (X := (sp9)) (Y := (sp9)))
private theorem fact113 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h296 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h297 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic182 _ _ Shared00.fact120 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (sp9)) (Y := (sp9)))
private theorem fact114 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h300 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic70 _ _ Shared03.fact308 («conditional_rule.product-perfectly-normal-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact115 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic1 _ _ _ Shared02.fact228 Shared02.fact227 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)))
private theorem fact116 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h305 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h306 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic183 _ _ Shared03.fact330 («conditional_rule.product-hereditarily-separable-factors» (X := (sp9)) (Y := (sp9)))
private theorem fact117 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h309 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic70 _ _ Shared00.fact119 («conditional_rule.product-extremally-disconnected-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact118 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h312 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h313 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic183 _ _ Shared00.fact121 («conditional_rule.product-f-space-factors» (X := (sp9)) (Y := (sp9)))
private theorem fact119 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h316 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h317 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic180 _ _ Shared00.fact116 («conditional_rule.product-dyadic» (X := (sp9)) (Y := (sp9)))
private theorem fact120 : TopologyByExample.EberleinCompactSpace (sp1) :=
  propLogic74 _ _ Shared03.fact315 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact121 : ¬(PreconnectedSpace (sp9)) :=
  propLogic19 _ _ _ Shared00.fact129 Shared00.fact115 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp9)))
private theorem fact122 : ¬(PreconnectedSpace (sp1)) :=
  have _h324 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h325 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic180 _ _ fact121 («conditional_rule.product-connected» (X := (sp9)) (Y := (sp9)))
private theorem fact123 : ¬(Finite (sp8)) :=
  propLogic92 _ _ _ Shared03.fact77 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact124 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact329 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact125 : ¬(Countable (sp8)) :=
  propLogic5 _ _ fact124 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp8)))
private theorem fact126 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic113 _ _ _ Shared03.fact42 Shared03.fact302 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact127 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic113 _ _ _ Shared03.fact97 Shared03.fact339 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact128 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact318 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact129 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared03.fact319 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact130 : ¬(FirstCountableTopology (sp8)) :=
  propLogic87 _ _ _ Shared03.fact307 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact131 : FrechetUrysohnSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact84 Shared03.fact322 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact132 : SequentialSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact89 Shared03.fact323 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact133 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact67 Shared03.fact324 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact134 : TopologyByExample.RadialSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact87 Shared00.fact126 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact135 : SeqCompactSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact76 Shared03.fact312 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact136 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic114 _ _ _ Shared03.fact80 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact137 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic115 _ _ _ Shared03.fact55 Shared00.fact104 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact138 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact308 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact139 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact86 Shared03.fact321 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact140 : CompletelyNormalSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact47 Shared00.fact99 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact141 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact330 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic92 _ _ _ Shared03.fact88 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact143 : ZeroDimensionalSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact98 Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact144 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic92 _ _ _ Shared03.fact79 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact145 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic92 _ _ _ Shared03.fact81 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact146 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared03.fact45 Shared03.fact304 Shared03.fact332 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact147 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic87 _ _ _ Shared00.fact116 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact148 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact71 Shared03.fact315 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact149 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact59 Shared03.fact316 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact150 : ¬(PreconnectedSpace (sp8)) :=
  have _h382 : Nonempty (ℕ → Bool) := inferInstance
  have _h383 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact151 : CompactSpace (sp8) :=
  propLogic113 _ _ _ Shared03.fact45 Shared03.fact304 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact152 : T2Space (sp8) :=
  propLogic113 _ _ _ Shared03.fact73 Shared03.fact310 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact153 : ¬(SecondCountableTopology (sp2)) :=
  have _h391 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ _ Shared01.fact106 («conditional_rule.product-second-countable-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact154 : ¬(Finite (sp2)) :=
  propLogic5 _ _ fact153 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact155 : ¬(Countable (sp2)) :=
  have _h395 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h396 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic96 _ _ _ Shared01.fact54 («conditional_rule.product-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact156 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic18 _ _ _ Shared01.fact43 Shared01.fact85 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem fact157 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic18 _ _ _ Shared01.fact80 Shared01.fact108 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact158 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h403 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h404 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic94 _ _ _ Shared01.fact103 («conditional_rule.product-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact159 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have _h407 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ _ Shared01.fact99 («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact160 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h410 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ _ Shared01.fact91 («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact161 : FirstCountableTopology (sp2) :=
  propLogic18 _ _ _ Shared01.fact42 Shared01.fact84 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact162 : FrechetUrysohnSpace (sp2) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp2)))
private theorem fact163 : SequentialSpace (sp2) :=
  propLogic97 _ _ _ _ _ _ _ _ _ Shared01.fact39 Shared01.fact41 Shared01.fact42 Shared01.fact93 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact164 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic99 _ _ _ _ _ _ _ Shared01.fact39 Shared01.fact41 Shared01.fact61 Shared01.fact94 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact165 : TopologyByExample.RadialSpace (sp2) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)))
private theorem fact166 : SeqCompactSpace (sp2) :=
  propLogic18 _ _ _ Shared01.fact78 Shared01.fact107 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact167 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h425 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h426 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic117 _ _ _ Shared01.fact68 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact168 : T2Space (sp2) :=
  propLogic18 _ _ _ Shared01.fact41 Shared01.fact83 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact169 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic28 _ _ _ fact168 fact166 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)))
private theorem fact170 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h433 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ _ Shared01.fact104 («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact171 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic157 _ _ _ _ _ _ _ _ _ Shared01.fact104 Shared01.fact79 Shared01.fact42 Shared01.fact63 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact172 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic1 _ _ _ fact168 fact171 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact173 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h440 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h441 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic95 _ _ _ Shared01.fact100 («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact174 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h444 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h445 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic96 _ _ _ Shared01.fact75 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h448 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h449 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic96 _ _ _ Shared01.fact81 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact176 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h452 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic70 _ _ Shared01.fact67 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact177 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h455 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h456 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic118 _ _ _ Shared01.fact69 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact178 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h459 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h460 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic119 _ _ _ _ _ Shared01.fact39 Shared01.fact72 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact179 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h463 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h464 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic94 _ _ _ Shared01.fact96 («conditional_rule.product-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact180 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h467 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h468 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic94 _ _ _ Shared01.fact97 («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact181 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic18 _ _ _ Shared01.fact52 Shared01.fact90 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact182 : ¬(PreconnectedSpace (sp2)) :=
  have _h473 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h474 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic94 _ _ _ Shared01.fact88 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact183 : CompactSpace (sp2) :=
  propLogic18 _ _ _ Shared01.fact39 Shared01.fact82 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact184 : ¬(Finite (sp3)) :=
  propLogic96 _ _ _ Shared01.fact62 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact185 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic94 _ _ _ Shared01.fact99 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact186 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact185 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact187 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic98 _ _ _ Shared01.fact43 Shared01.fact85 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact188 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic98 _ _ _ Shared01.fact80 Shared01.fact108 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact189 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic94 _ _ _ Shared01.fact103 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact190 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ Shared01.fact91 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact191 : FirstCountableTopology (sp3) :=
  propLogic98 _ _ _ Shared01.fact42 Shared01.fact84 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact192 : FrechetUrysohnSpace (sp3) :=
  propLogic98 _ _ _ Shared01.fact70 Shared01.fact92 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact193 : SequentialSpace (sp3) :=
  propLogic98 _ _ _ Shared01.fact77 Shared01.fact93 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact194 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic98 _ _ _ Shared01.fact61 Shared01.fact94 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact195 : TopologyByExample.RadialSpace (sp3) :=
  propLogic98 _ _ _ Shared01.fact74 Shared01.fact105 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact196 : SeqCompactSpace (sp3) :=
  propLogic98 _ _ _ Shared01.fact78 Shared01.fact107 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact197 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic117 _ _ _ Shared01.fact68 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact198 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic101 _ _ _ Shared01.fact49 Shared01.fact89 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact199 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic94 _ _ _ Shared01.fact104 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact200 : TopologyByExample.HereditarilyParacompactSpace (sp3) :=
  propLogic98 _ _ _ Shared01.fact71 Shared01.fact86 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact201 : CompletelyNormalSpace (sp3) :=
  propLogic98 _ _ _ Shared01.fact45 Shared01.fact87 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact202 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic94 _ _ _ Shared01.fact100 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact203 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic96 _ _ _ Shared01.fact75 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic96 _ _ _ Shared01.fact81 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact205 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic96 _ _ _ Shared01.fact67 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact206 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic96 _ _ _ Shared01.fact69 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact207 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ Shared01.fact39 Shared01.fact82 Shared01.fact72 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact208 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic94 _ _ _ Shared01.fact96 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact209 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic94 _ _ _ Shared01.fact97 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact210 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic98 _ _ _ Shared01.fact52 Shared01.fact90 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact211 : ¬(PreconnectedSpace (sp3)) :=
  have _h533 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h534 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact212 : CompactSpace (sp3) :=
  propLogic98 _ _ _ Shared01.fact39 Shared01.fact82 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact213 : T2Space (sp3) :=
  propLogic98 _ _ _ Shared01.fact41 Shared01.fact83 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
-- 0000000011111100000000000111: uniform-cone(fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) := ⟨fact1, fact3, Shared03.fact343, Shared03.fact356, fact4, fact2, fact5, fact6, Shared03.fact352, fact7, fact8, Shared03.fact353, Shared03.fact354, fact9, Shared03.fact350, fact10, fact11, Shared03.fact345, fact12, fact13, fact14, fact16, fact15, fact17, fact18, fact19, Shared03.fact351, Shared03.fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  Core.mk_realises 234897152 (dec_false fact1) (dec_false fact3) (dec_false Shared03.fact343) (dec_false Shared03.fact356) (dec_false fact4) (dec_false fact2) (dec_false fact5) (dec_false fact6) (dec_true Shared03.fact352) (dec_true fact7) (dec_true fact8) (dec_true Shared03.fact353) (dec_true Shared03.fact354) (dec_true fact9) (dec_false Shared03.fact350) (dec_false fact10) (dec_false fact11) (dec_false Shared03.fact345) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact16) (dec_false fact15) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_true Shared03.fact351) (dec_true Shared03.fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨Shared03.fact344, Shared03.fact355⟩, realises35⟩
-- 0000000011111100000010000110: product(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact21, fact22, Shared03.fact264, Shared03.fact296, fact23, Shared03.fact294, Shared03.fact277, Shared03.fact282, Shared03.fact283, Shared03.fact295, Shared03.fact281, Shared03.fact292, Shared03.fact273, fact24, Shared03.fact274, Shared03.fact291, Shared03.fact284, Shared03.fact269, Shared03.fact288, Shared03.fact293, Shared03.fact300, fact25, fact26, Shared03.fact290, fact27, fact28, Shared03.fact275, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  Core.mk_realises 101728000 (dec_false fact21) (dec_false fact22) (dec_false Shared03.fact264) (dec_false Shared03.fact296) (dec_false fact23) (dec_false Shared03.fact294) (dec_false Shared03.fact277) (dec_false Shared03.fact282) (dec_true Shared03.fact283) (dec_true Shared03.fact295) (dec_true Shared03.fact281) (dec_true Shared03.fact292) (dec_true Shared03.fact273) (dec_true fact24) (dec_false Shared03.fact274) (dec_false Shared03.fact291) (dec_false Shared03.fact284) (dec_false Shared03.fact269) (dec_false Shared03.fact288) (dec_false Shared03.fact293) (dec_true Shared03.fact300) (dec_false fact25) (dec_false fact26) (dec_false Shared03.fact290) (dec_false fact27) (dec_true fact28) (dec_true Shared03.fact275) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨Shared03.fact265, Shared03.fact270⟩, realises38⟩
-- 0000000011111100000110000110: product(fort-two-to-c, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact40, fact41, fact42, fact43, fact44, fact45, fact47, fact48, fact50, fact49, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact39, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  Core.mk_realises 102252288 (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_false fact47) (dec_false fact48) (dec_false fact50) (dec_false fact49) (dec_false fact51) (dec_true fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_true fact39) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact60, fact46⟩, realises40⟩
-- 0000000011111100110010000110: sum(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact61, fact63, fact64, fact65, fact66, fact62, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  Core.mk_realises 101924608 (dec_false fact61) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact62) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_true fact87) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact89, fact90⟩, realises48⟩
-- 0000000011111100110110000110: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) := ⟨Shared00.fact83, Shared00.fact76, Shared03.fact263, Shared03.fact262, Shared00.fact91, Shared03.fact286, Shared03.fact276, Shared03.fact267, Shared03.fact278, Shared03.fact279, Shared03.fact280, Shared03.fact285, Shared03.fact272, Shared00.fact86, Shared03.fact349, Shared03.fact268, Shared03.fact297, Shared03.fact348, Shared03.fact287, Shared03.fact271, Shared03.fact299, Shared00.fact85, Shared00.fact87, Shared03.fact289, Shared00.fact82, Shared03.fact258, Shared03.fact259, Shared00.fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  Core.mk_realises 102448896 (dec_false Shared00.fact83) (dec_false Shared00.fact76) (dec_false Shared03.fact263) (dec_false Shared03.fact262) (dec_false Shared00.fact91) (dec_false Shared03.fact286) (dec_false Shared03.fact276) (dec_false Shared03.fact267) (dec_true Shared03.fact278) (dec_true Shared03.fact279) (dec_true Shared03.fact280) (dec_true Shared03.fact285) (dec_true Shared03.fact272) (dec_true Shared00.fact86) (dec_false Shared03.fact349) (dec_false Shared03.fact268) (dec_true Shared03.fact297) (dec_true Shared03.fact348) (dec_false Shared03.fact287) (dec_true Shared03.fact271) (dec_true Shared03.fact299) (dec_false Shared00.fact85) (dec_false Shared00.fact87) (dec_false Shared03.fact289) (dec_false Shared00.fact82) (dec_true Shared03.fact258) (dec_true Shared03.fact259) (dec_false Shared00.fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, ⟨Shared03.fact260, Shared03.fact261⟩, realises49⟩
-- 0011000011111100000010000110: product(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(Finite ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact93, fact94, Shared03.fact303, Shared03.fact340, fact95, Shared03.fact337, Shared03.fact320, Shared03.fact326, Shared03.fact327, Shared03.fact338, Shared03.fact325, Shared03.fact335, Shared03.fact313, fact96, Shared03.fact314, Shared03.fact334, Shared03.fact328, Shared03.fact309, Shared03.fact331, Shared03.fact336, Shared03.fact342, fact97, fact98, Shared03.fact333, fact99, fact100, Shared03.fact317, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  Core.mk_realises 101728012 (dec_false fact93) (dec_false fact94) (dec_true Shared03.fact303) (dec_true Shared03.fact340) (dec_false fact95) (dec_false Shared03.fact337) (dec_false Shared03.fact320) (dec_false Shared03.fact326) (dec_true Shared03.fact327) (dec_true Shared03.fact338) (dec_true Shared03.fact325) (dec_true Shared03.fact335) (dec_true Shared03.fact313) (dec_true fact96) (dec_false Shared03.fact314) (dec_false Shared03.fact334) (dec_false Shared03.fact328) (dec_false Shared03.fact309) (dec_false Shared03.fact331) (dec_false Shared03.fact336) (dec_true Shared03.fact342) (dec_false fact97) (dec_false fact98) (dec_false Shared03.fact333) (dec_false fact99) (dec_true fact100) (dec_true Shared03.fact317) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨Shared03.fact305, Shared03.fact311⟩, realises120⟩
-- 0011000011111100000110000110: product(fort-uncountable, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact103, fact106, Shared02.fact218, Shared02.fact244, fact107, fact108, fact109, fact110, Shared02.fact235, fact111, fact112, Shared02.fact239, Shared02.fact230, fact113, Shared02.fact231, fact114, fact115, Shared02.fact227, fact116, Shared02.fact242, Shared02.fact246, fact117, fact118, Shared02.fact238, fact119, fact120, Shared02.fact234, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  Core.mk_realises 102252300 (dec_false fact103) (dec_false fact106) (dec_true Shared02.fact218) (dec_true Shared02.fact244) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true Shared02.fact235) (dec_true fact111) (dec_true fact112) (dec_true Shared02.fact239) (dec_true Shared02.fact230) (dec_true fact113) (dec_false Shared02.fact231) (dec_false fact114) (dec_false fact115) (dec_false Shared02.fact227) (dec_false fact116) (dec_true Shared02.fact242) (dec_true Shared02.fact246) (dec_false fact117) (dec_false fact118) (dec_false Shared02.fact238) (dec_false fact119) (dec_true fact120) (dec_true Shared02.fact234) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨Shared02.fact220, Shared02.fact228⟩, realises122⟩
-- 0011000011111100110010000110: sum(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact123, fact125, fact126, fact127, fact128, fact124, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  Core.mk_realises 101924620 (dec_false fact123) (dec_false fact125) (dec_true fact126) (dec_true fact127) (dec_false fact128) (dec_false fact124) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_true fact132) (dec_true fact133) (dec_true fact134) (dec_true fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact151, fact152⟩, realises130⟩
-- 0011000011111100110110000110: fort-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(Finite (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (OnePoint (WithDiscreteTopology ℝ)))) ∧ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) := ⟨Shared02.fact223, fact105, Shared03.fact302, Shared03.fact339, Shared03.fact318, Shared03.fact329, Shared03.fact319, Shared03.fact307, Shared03.fact322, Shared03.fact323, Shared03.fact324, Shared00.fact126, Shared03.fact312, Shared00.fact120, Shared00.fact104, Shared03.fact308, Shared03.fact321, Shared00.fact99, Shared03.fact330, Shared02.fact241, Shared03.fact341, Shared00.fact119, Shared00.fact121, Shared03.fact332, Shared00.fact116, Shared03.fact315, Shared03.fact316, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow (OnePoint (WithDiscreteTopology ℝ)) = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  Core.mk_realises 102448908 (dec_false Shared02.fact223) (dec_false fact105) (dec_true Shared03.fact302) (dec_true Shared03.fact339) (dec_false Shared03.fact318) (dec_false Shared03.fact329) (dec_false Shared03.fact319) (dec_false Shared03.fact307) (dec_true Shared03.fact322) (dec_true Shared03.fact323) (dec_true Shared03.fact324) (dec_true Shared00.fact126) (dec_true Shared03.fact312) (dec_true Shared00.fact120) (dec_false Shared00.fact104) (dec_false Shared03.fact308) (dec_true Shared03.fact321) (dec_true Shared00.fact99) (dec_false Shared03.fact330) (dec_true Shared02.fact241) (dec_true Shared03.fact341) (dec_false Shared00.fact119) (dec_false Shared00.fact121) (dec_false Shared03.fact332) (dec_false Shared00.fact116) (dec_true Shared03.fact315) (dec_true Shared03.fact316) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  ⟨(OnePoint (WithDiscreteTopology ℝ)), inferInstance, ⟨Shared03.fact304, Shared03.fact310⟩, realises131⟩
-- 0011000111111100000000000010: product(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(Finite ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact169, fact170, fact172, fact171, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  Core.mk_realises 67125132 (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165) (dec_true fact166) (dec_true fact167) (dec_false fact169) (dec_false fact170) (dec_false fact172) (dec_false fact171) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact183, fact168⟩, realises134⟩
-- 0011000111111100110000000010: sum(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(Finite ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact184, fact186, fact187, fact188, fact189, fact185, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  Core.mk_realises 67321740 (dec_false fact184) (dec_false fact186) (dec_true fact187) (dec_true fact188) (dec_false fact189) (dec_false fact185) (dec_false fact190) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact212, fact213⟩, realises143⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
