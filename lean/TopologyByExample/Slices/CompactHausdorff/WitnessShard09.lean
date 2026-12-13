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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.Helly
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.MediumCluster3MainClosures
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp1 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp2 := TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp3 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp4 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.Helly.Space)
private theorem fact0 : ¬(Finite (sp3)) :=
  propLogic98 _ _ _ Shared02.fact63 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1 : ¬(Countable (sp3)) :=
  propLogic98 _ _ _ Shared02.fact53 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared02.fact43 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact3 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic98 _ _ _ Shared02.fact42 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic98 _ _ _ Shared02.fact70 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic98 _ _ _ Shared02.fact68 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared02.fact54 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp3)) :=
  propLogic98 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact8 : FrechetUrysohnSpace (sp3) :=
  propLogic100 _ _ _ Shared02.fact55 Shared02.fact91 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact9 : SequentialSpace (sp3) :=
  propLogic100 _ _ _ Shared02.fact56 Shared02.fact92 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact10 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic100 _ _ _ Shared02.fact57 Shared02.fact93 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact11 : TopologyByExample.RadialSpace (sp3) :=
  propLogic100 _ _ _ Shared02.fact73 Shared02.fact113 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact12 : SeqCompactSpace (sp3) :=
  propLogic100 _ _ _ Shared02.fact74 Shared02.fact115 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic105 _ _ _ Shared02.fact67 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic103 _ _ _ Shared02.fact52 Shared02.fact82 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic98 _ _ _ Shared02.fact72 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact111 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact79 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic98 _ _ _ Shared02.fact69 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact114 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic98 _ _ _ Shared02.fact62 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic98 _ _ _ Shared02.fact64 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared02.fact40 Shared02.fact78 Shared02.fact71 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic98 _ _ _ Shared02.fact60 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact97 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact86 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h56 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition28 : Nonempty TopologyByExample.Helly.Space := by
  have h58 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h58
private theorem fact29 : ¬(PreconnectedSpace (sp3)) :=
  have _h57 : Nonempty TopologyByExample.FortTwoToC.Space := condition27
  have _h59 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact30 : CompactSpace (sp3) :=
  propLogic100 _ _ _ Shared02.fact40 Shared02.fact78 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact31 : T2Space (sp3) :=
  propLogic100 _ _ _ Shared02.fact41 Shared02.fact98 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact32 : ¬(Finite (sp4)) :=
  propLogic98 _ _ _ Shared00.fact136 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact33 : ¬(Countable (sp4)) :=
  propLogic98 _ _ _ Shared00.fact125 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact34 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared03.fact236 Shared02.fact77 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact35 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic100 _ _ _ Shared03.fact267 Shared02.fact117 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact36 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact127 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact37 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact141 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact38 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared00.fact128 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact39 : ¬(FirstCountableTopology (sp4)) :=
  propLogic98 _ _ _ Shared03.fact241 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact40 : FrechetUrysohnSpace (sp4) :=
  propLogic100 _ _ _ Shared03.fact246 Shared02.fact91 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact41 : SequentialSpace (sp4) :=
  propLogic100 _ _ _ Shared03.fact250 Shared02.fact92 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact42 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic100 _ _ _ Shared03.fact251 Shared02.fact93 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact43 : TopologyByExample.RadialSpace (sp4) :=
  propLogic100 _ _ _ Shared00.fact145 Shared02.fact113 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact44 : SeqCompactSpace (sp4) :=
  propLogic100 _ _ _ Shared03.fact264 Shared02.fact115 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact45 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic105 _ _ _ Shared00.fact139 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact46 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic103 _ _ _ Shared00.fact122 Shared02.fact82 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact47 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic98 _ _ _ Shared03.fact242 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact48 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact111 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact49 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact79 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact50 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact142 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact114 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact52 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact118 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact53 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic98 _ _ _ Shared00.fact138 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact54 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact140 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact55 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared03.fact238 Shared02.fact78 Shared03.fact258 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact56 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic98 _ _ _ Shared00.fact135 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact57 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact97 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact58 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact86 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition59 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h120 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h120
private theorem fact60 : ¬(PreconnectedSpace (sp4)) :=
  have _h121 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition59
  have _h122 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact61 : CompactSpace (sp4) :=
  propLogic100 _ _ _ Shared03.fact238 Shared02.fact78 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact62 : T2Space (sp4) :=
  propLogic100 _ _ _ Shared03.fact243 Shared02.fact98 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty (ℕ → Bool) := by
  have h129 : Nonempty (ℕ → Bool) := inferInstance
  exact h129
private theorem fact64 : ¬(Finite (sp6)) :=
  have _h130 : Nonempty (ℕ → Bool) := condition63
  have _h131 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic56 _ _ _ Shared03.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact65 : ¬(Countable (sp6)) :=
  have _h134 : Nonempty (ℕ → Bool) := condition63
  have _h135 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic56 _ _ _ Shared03.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact66 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic47 _ _ _ Shared03.fact76 Shared02.fact77 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) (h1 := h1) (h2 := h2))
private theorem fact67 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic47 _ _ _ Shared03.fact130 Shared02.fact117 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact68 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h142 : Nonempty (ℕ → Bool) := condition63
  have _h143 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic71 _ _ _ Shared02.fact85 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact69 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic47 _ _ _ Shared03.fact98 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact70 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact69 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)))
private theorem fact71 : FirstCountableTopology (sp6) :=
  propLogic47 _ _ _ Shared03.fact113 Shared02.fact90 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact72 : FrechetUrysohnSpace (sp6) :=
  propLogic13 _ _ fact71 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp6)))
private theorem fact73 : SequentialSpace (sp6) :=
  propLogic57 _ _ _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact128 Shared03.fact113 Shared02.fact92 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact74 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic51 _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact128 Shared03.fact102 Shared02.fact93 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact75 : TopologyByExample.RadialSpace (sp6) :=
  propLogic13 _ _ fact72 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact76 : SeqCompactSpace (sp6) :=
  propLogic47 _ _ _ Shared03.fact117 Shared02.fact115 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact77 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h162 : Nonempty (ℕ → Bool) := condition63
  have _h163 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic119 _ _ _ Shared03.fact118 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact78 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic52 _ _ fact74 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp6)))
private theorem fact79 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h168 : Nonempty (ℕ → Bool) := condition63
  propLogic40 _ _ Shared02.fact84 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact80 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h171 : Nonempty (ℕ → Bool) := condition63
  have _h172 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic54 _ _ _ Shared02.fact111 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact81 : ¬(CompletelyNormalSpace (sp6)) :=
  have _h175 : Nonempty (ℕ → Bool) := condition63
  propLogic40 _ _ Shared02.fact79 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact82 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h178 : Nonempty (ℕ → Bool) := condition63
  have _h179 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic54 _ _ _ Shared02.fact102 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact83 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h182 : Nonempty (ℕ → Bool) := condition63
  have _h183 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h186 : Nonempty (ℕ → Bool) := condition63
  have _h187 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic71 _ _ _ Shared02.fact118 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact85 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h190 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic40 _ _ Shared03.fact109 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact86 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h193 : Nonempty (ℕ → Bool) := condition63
  have _h194 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic163 _ _ _ Shared03.fact110 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact87 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h197 : Nonempty (ℕ → Bool) := condition63
  have _h198 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic55 _ _ _ _ _ Shared02.fact78 Shared02.fact112 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact88 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h201 : Nonempty (ℕ → Bool) := condition63
  have _h202 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic71 _ _ _ Shared02.fact96 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact89 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h205 : Nonempty (ℕ → Bool) := condition63
  have _h206 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic71 _ _ _ Shared02.fact97 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact90 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h209 : Nonempty (ℕ → Bool) := condition63
  have _h210 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic71 _ _ _ Shared02.fact86 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact91 : ¬(PreconnectedSpace (sp6)) :=
  have _h213 : Nonempty (ℕ → Bool) := condition63
  have _h214 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic56 _ _ _ Shared03.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact92 : CompactSpace (sp6) :=
  propLogic47 _ _ _ Shared03.fact79 Shared02.fact78 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact93 : T2Space (sp6) :=
  propLogic47 _ _ _ Shared03.fact128 Shared02.fact98 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h222 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h222
private theorem fact95 : ¬(Finite (sp5)) :=
  have _h221 : Nonempty (ℕ → Bool) := condition63
  have _h223 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic56 _ _ _ Shared03.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact96 : ¬(Countable (sp5)) :=
  have _h226 : Nonempty (ℕ → Bool) := condition63
  have _h227 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic56 _ _ _ Shared03.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact97 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic47 _ _ _ Shared03.fact76 Shared00.fact149 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact98 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic47 _ _ _ Shared03.fact130 Shared00.fact182 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h234 : Nonempty (ℕ → Bool) := condition63
  have _h235 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic71 _ _ _ Shared00.fact157 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact100 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact98 Shared00.fact165 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact101 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact100 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact102 : ¬(FirstCountableTopology (sp5)) :=
  have _h242 : Nonempty (ℕ → Bool) := condition63
  propLogic40 _ _ Shared00.fact175 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact103 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h246 : Nonempty (ℕ → Bool) := condition63
  have _h247 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic54 _ _ _ Shared00.fact181 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact104 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact105 : SequentialSpace (sp5) :=
  propLogic57 _ _ _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact128 Shared03.fact113 Shared00.fact167 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact106 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic51 _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact128 Shared03.fact102 Shared00.fact168 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact107 : SeqCompactSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact117 Shared00.fact170 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact108 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h257 : Nonempty (ℕ → Bool) := condition63
  have _h258 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic119 _ _ _ Shared03.fact118 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact109 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic52 _ _ fact106 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp5)))
private theorem fact110 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h263 : Nonempty (ℕ → Bool) := condition63
  propLogic40 _ _ Shared00.fact180 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact111 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h266 : Nonempty (ℕ → Bool) := condition63
  have _h267 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic54 _ _ _ Shared00.fact177 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact112 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h270 : Nonempty (ℕ → Bool) := condition63
  propLogic40 _ _ Shared00.fact151 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact113 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h273 : Nonempty (ℕ → Bool) := condition63
  have _h274 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic54 _ _ _ Shared00.fact163 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact114 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h277 : Nonempty (ℕ → Bool) := condition63
  have _h278 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact115 : ZeroDimensionalSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact132 Shared00.fact183 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact116 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h283 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic40 _ _ Shared03.fact109 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact117 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h286 : Nonempty (ℕ → Bool) := condition63
  have _h287 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic163 _ _ _ Shared03.fact110 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact118 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h290 : Nonempty (ℕ → Bool) := condition63
  have _h291 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic55 _ _ _ _ _ Shared00.fact150 Shared00.fact178 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact119 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h294 : Nonempty (ℕ → Bool) := condition63
  have _h295 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic71 _ _ _ Shared00.fact156 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact120 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h298 : Nonempty (ℕ → Bool) := condition63
  have _h299 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic71 _ _ _ Shared00.fact169 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact121 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h302 : Nonempty (ℕ → Bool) := condition63
  have _h303 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic71 _ _ _ Shared00.fact162 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact122 : ¬(PreconnectedSpace (sp5)) :=
  have _h306 : Nonempty (ℕ → Bool) := condition63
  have _h307 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic56 _ _ _ Shared03.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact123 : CompactSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact79 Shared00.fact150 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact124 : T2Space (sp5) :=
  propLogic47 _ _ _ Shared03.fact128 Shared00.fact153 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact125 : ¬(Finite (sp0)) :=
  propLogic98 _ _ _ Shared02.fact63 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact126 : ¬(Countable (sp0)) :=
  propLogic98 _ _ _ Shared02.fact53 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact127 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared02.fact43 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact128 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic98 _ _ _ Shared02.fact42 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact129 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact70 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact130 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact68 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact131 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared02.fact54 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact132 : ¬(FirstCountableTopology (sp0)) :=
  propLogic98 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact133 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic96 _ _ _ Shared00.fact161 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact134 : SequentialSpace (sp0) :=
  propLogic100 _ _ _ Shared02.fact56 Shared00.fact167 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact135 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic100 _ _ _ Shared02.fact57 Shared00.fact168 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact136 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic96 _ _ _ Shared00.fact181 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact137 : SeqCompactSpace (sp0) :=
  propLogic100 _ _ _ Shared02.fact74 Shared00.fact170 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact138 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic105 _ _ _ Shared02.fact67 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact139 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic103 _ _ _ Shared02.fact52 Shared00.fact160 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact140 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact72 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact141 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic96 _ _ _ Shared00.fact177 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact142 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic96 _ _ _ Shared00.fact151 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact143 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact69 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact144 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic100 _ _ _ Shared02.fact47 Shared00.fact152 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact145 : ZeroDimensionalSpace (sp0) :=
  propLogic100 _ _ _ Shared02.fact48 Shared00.fact183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact146 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic98 _ _ _ Shared02.fact62 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact147 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact64 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact148 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared02.fact40 Shared00.fact150 Shared02.fact71 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact149 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact60 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact150 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic96 _ _ _ Shared00.fact169 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact151 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic96 _ _ _ Shared00.fact162 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact152 : ¬(PreconnectedSpace (sp0)) :=
  have _h368 : Nonempty TopologyByExample.FortTwoToC.Space := condition27
  have _h369 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact153 : CompactSpace (sp0) :=
  propLogic100 _ _ _ Shared02.fact40 Shared00.fact150 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact154 : T2Space (sp0) :=
  propLogic100 _ _ _ Shared02.fact41 Shared00.fact153 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact155 : ¬(Finite (sp1)) :=
  propLogic98 _ _ _ Shared00.fact136 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact156 : ¬(Countable (sp1)) :=
  propLogic98 _ _ _ Shared00.fact125 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact157 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared03.fact236 Shared00.fact149 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact158 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic100 _ _ _ Shared03.fact267 Shared00.fact182 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact159 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic98 _ _ _ Shared00.fact127 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact160 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic98 _ _ _ Shared00.fact141 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact161 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared00.fact128 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact162 : ¬(FirstCountableTopology (sp1)) :=
  propLogic98 _ _ _ Shared03.fact241 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact163 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact161 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact164 : SequentialSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact250 Shared00.fact167 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact165 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact251 Shared00.fact168 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact166 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact181 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact167 : SeqCompactSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact264 Shared00.fact170 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact168 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic105 _ _ _ Shared00.fact139 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact169 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic103 _ _ _ Shared00.fact122 Shared00.fact160 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact170 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic98 _ _ _ Shared03.fact242 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact171 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact177 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact172 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact151 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact173 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic98 _ _ _ Shared00.fact142 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact174 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact262 Shared00.fact152 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact175 : ZeroDimensionalSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact269 Shared00.fact183 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact176 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic98 _ _ _ Shared00.fact138 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact177 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic98 _ _ _ Shared00.fact140 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact178 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared03.fact238 Shared00.fact150 Shared03.fact258 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact179 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic98 _ _ _ Shared00.fact135 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact180 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact169 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact181 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact162 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact182 : ¬(PreconnectedSpace (sp1)) :=
  have _h430 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition59
  have _h431 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact183 : CompactSpace (sp1) :=
  propLogic100 _ _ _ Shared03.fact238 Shared00.fact150 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact184 : T2Space (sp1) :=
  propLogic100 _ _ _ Shared03.fact243 Shared00.fact153 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact185 : ¬(SecondCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ Shared00.fact163 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact186 : ¬(SecondCountableTopology (sp2)) :=
  propLogic60 _ _ fact185 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact187 : ¬(Finite (sp2)) :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact188 : TopologyByExample.RealcompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic53 _ _ _ Shared00.fact150 Shared00.fact153 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact189 : CompletelyRegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic5 _ _ fact188 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact190 : CompletelyRegularSpace (sp2) :=
  propLogic185 _ _ fact189 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h451 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic61 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact192 : ¬(Countable (sp2)) :=
  propLogic7 _ _ _ fact190 fact191 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (sp2)))
private theorem fact193 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic60 _ _ Shared00.fact157 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact194 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic48 _ _ Shared00.fact165 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact195 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic48 _ _ Shared00.fact166 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact196 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic60 _ _ Shared00.fact161 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact197 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h463 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic35 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact198 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic59 _ _ Shared00.fact160 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact199 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic59 _ _ Shared00.fact180 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact200 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic60 _ _ Shared00.fact151 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact201 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic1 _ _ _ Shared00.fact335 fact200 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact202 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic59 _ _ Shared00.fact163 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact203 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h476 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic61 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact204 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h480 : Nonempty TopologyByExample.FranklinCompact.Space := condition94
  propLogic61 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact205 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp2)))
private theorem fact206 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic60 _ _ Shared00.fact171 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact207 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic60 _ _ Shared00.fact156 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact208 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic59 _ _ Shared00.fact169 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact209 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic59 _ _ Shared00.fact162 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact210 : ¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_firstCountableTopology
private theorem fact211 : ¬(SecondCountableTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact210 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact212 : ¬(Finite TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact213 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.MediumCluster3MainClosures.hellyModDoubleArrow_not_hasCountableDispersionSet
private theorem fact214 : ¬(Countable TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact215 : Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum := TopologyByExample.HellyModDoubleArrow.cardinalityAtMostContinuum
private theorem fact216 : TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.weightAtMostContinuum
private theorem fact217 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact210 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact218 : TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.separableSpace
private theorem fact219 : ∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact218 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact220 : FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.frechetUrysohnSpace
private theorem fact221 : SequentialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic13 _ _ fact220 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact222 : TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact223 : TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic13 _ _ fact220 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact224 : CompactSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.compactSpace
private theorem fact225 : CountablyCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic13 _ _ fact224 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact226 : SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic27 _ _ _ fact221 fact225 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact227 : ¬(AlexandrovDiscrete TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact228 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic172 _ _ _ fact221 fact227 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2))
private theorem fact229 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic15 _ _ fact215 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact230 : ¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_completelyNormalSpace
private theorem fact231 : ¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact232 : T2Space TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.t2Space
private theorem fact233 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic1 _ _ _ fact232 fact230 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact234 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_hereditarilySeparableSpace
private theorem fact235 : T1Space TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic5 _ _ fact232 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact236 : ¬(TotallyDisconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact237 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic11 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact238 : LocallyPathConnectedSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.MediumCluster3MainClosures.hellyModDoubleArrow_locallyPathConnectedSpace
private theorem fact239 : LocallyConnectedSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact240 : ¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic8 _ _ _ fact239 fact231 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact241 : ¬(TotallySeparatedSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact242 : ¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic11 _ _ _ fact232 fact241 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact243 : TopologyByExample.RealcompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic53 _ _ _ fact224 fact232 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact244 : CompletelyRegularSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact245 : ¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic31 _ _ _ _ fact244 fact232 fact228 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := by
  have h542 : (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.HellyModDoubleArrow.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
  have h541 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := propLogic4 (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) fact230 h542
  exact h541
private theorem fact247 : ¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic20 _ _ _ fact223 fact217 (fun _ _ ↦ «conditional_rule.dyadic-radial-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact248 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic7 _ _ _ fact219 fact217 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2))
private theorem fact249 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic20 _ _ _ fact218 fact217 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact250 : PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.preconnectedSpace
-- 0000000011111100000000000000: sum(fort-two-to-c, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (16128 : Nat).testBit i.val) :=
  Core.mk_realises 16128 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact8) (dec_true fact9) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16128 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact30, fact31⟩, realises10⟩
-- 0011000011111100000000000000: sum(fort-uncountable, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (16140 : Nat).testBit i.val) :=
  Core.mk_realises 16140 (dec_false fact32) (dec_false fact33) (dec_true fact34) (dec_true fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16140 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact61, fact62⟩, realises11⟩
-- 0011011111111100000000000000: product(cantor-set, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.Helly.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) := ⟨fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.Helly.Space)) = (fun i ↦ (16364 : Nat).testBit i.val) :=
  Core.mk_realises 16364 (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_true fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16364 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact92, fact93⟩, realises14⟩
-- 0011011001101100000010000000: product(cantor-set, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact104, fact105, fact106, fact103, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  Core.mk_realises 1062508 (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_true fact98) (dec_false fact99) (dec_true fact100) (dec_true fact101) (dec_false fact102) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_false fact103) (dec_true fact107) (dec_true fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062508 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact123, fact124⟩, realises35⟩
-- 0000000001101100000110000000: sum(fort-two-to-c, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1586688 : Nat).testBit i.val) :=
  Core.mk_realises 1586688 (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact153, fact154⟩, realises63⟩
-- 0011000001101100000110000000: sum(fort-uncountable, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1586700 : Nat).testBit i.val) :=
  Core.mk_realises 1586700 (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_true fact165) (dec_false fact166) (dec_true fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586700 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact183, fact184⟩, realises64⟩
-- 0011011001101100000110000000: franklin-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(Finite TopologyByExample.FranklinCompact.Space)) ∧ (¬(Countable TopologyByExample.FranklinCompact.Space)) ∧ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) ∧ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space)) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space)) ∧ (SeqCompactSpace TopologyByExample.FranklinCompact.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.FranklinCompact.Space)) := ⟨Shared00.fact171, Shared00.fact164, Shared00.fact149, Shared00.fact182, Shared00.fact157, Shared00.fact165, Shared00.fact166, Shared00.fact175, Shared00.fact161, Shared00.fact167, Shared00.fact168, Shared00.fact181, Shared00.fact170, Shared00.fact176, Shared00.fact160, Shared00.fact180, Shared00.fact177, Shared00.fact151, Shared00.fact163, Shared00.fact152, Shared00.fact183, Shared00.fact173, Shared00.fact174, Shared00.fact178, Shared00.fact156, Shared00.fact169, Shared00.fact162, Shared00.fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow (TopologyByExample.FranklinCompact.Space) = (fun i ↦ (1586796 : Nat).testBit i.val) :=
  Core.mk_realises 1586796 (dec_false Shared00.fact171) (dec_false Shared00.fact164) (dec_true Shared00.fact149) (dec_true Shared00.fact182) (dec_false Shared00.fact157) (dec_true Shared00.fact165) (dec_true Shared00.fact166) (dec_false Shared00.fact175) (dec_false Shared00.fact161) (dec_true Shared00.fact167) (dec_true Shared00.fact168) (dec_false Shared00.fact181) (dec_true Shared00.fact170) (dec_true Shared00.fact176) (dec_false Shared00.fact160) (dec_false Shared00.fact180) (dec_false Shared00.fact177) (dec_false Shared00.fact151) (dec_false Shared00.fact163) (dec_true Shared00.fact152) (dec_true Shared00.fact183) (dec_false Shared00.fact173) (dec_false Shared00.fact174) (dec_false Shared00.fact178) (dec_false Shared00.fact156) (dec_false Shared00.fact169) (dec_false Shared00.fact162) (dec_false Shared00.fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1586796 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FranklinCompact.Space), inferInstance, ⟨Shared00.fact150, Shared00.fact153⟩, realises65⟩
-- 0001000000011100010010010000: lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(Finite TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space)) := ⟨Shared01.fact200, Shared01.fact189, Shared01.fact177, Shared01.fact185, Shared01.fact207, Shared01.fact205, Shared01.fact191, Shared01.fact190, Shared01.fact202, Shared01.fact201, Shared01.fact192, Shared01.fact204, Shared01.fact209, Shared01.fact196, Shared01.fact184, Shared01.fact208, Shared01.fact203, Shared01.fact180, Shared01.fact206, Shared01.fact188, Shared01.fact181, Shared01.fact198, Shared01.fact199, Shared01.fact179, Shared01.fact194, Shared01.fact195, Shared01.fact186, Shared01.fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.LexicographicCubeKappa.Space) = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  Core.mk_realises 9582600 (dec_false Shared01.fact200) (dec_false Shared01.fact189) (dec_false Shared01.fact177) (dec_true Shared01.fact185) (dec_false Shared01.fact207) (dec_false Shared01.fact205) (dec_false Shared01.fact191) (dec_false Shared01.fact190) (dec_false Shared01.fact202) (dec_false Shared01.fact201) (dec_false Shared01.fact192) (dec_true Shared01.fact204) (dec_true Shared01.fact209) (dec_true Shared01.fact196) (dec_false Shared01.fact184) (dec_false Shared01.fact208) (dec_false Shared01.fact203) (dec_true Shared01.fact180) (dec_false Shared01.fact206) (dec_false Shared01.fact188) (dec_true Shared01.fact181) (dec_false Shared01.fact198) (dec_false Shared01.fact199) (dec_true Shared01.fact179) (dec_false Shared01.fact194) (dec_false Shared01.fact195) (dec_false Shared01.fact186) (dec_false Shared01.fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicCubeKappa.Space), inferInstance, ⟨Shared01.fact178, Shared01.fact187⟩, realises87⟩
-- 0011011001101100000000000001: uniform-cone(franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) := ⟨fact187, fact192, Shared00.fact325, Shared00.fact336, fact193, fact194, fact195, Shared00.fact331, fact196, Shared00.fact333, Shared00.fact330, Shared00.fact332, Shared00.fact334, fact197, fact198, fact199, fact201, fact200, fact202, fact203, fact191, fact205, fact204, fact206, fact207, fact208, fact209, Shared00.fact329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  Core.mk_realises 134231660 (dec_false fact187) (dec_false fact192) (dec_true Shared00.fact325) (dec_true Shared00.fact336) (dec_false fact193) (dec_true fact194) (dec_true fact195) (dec_false Shared00.fact331) (dec_false fact196) (dec_true Shared00.fact333) (dec_true Shared00.fact330) (dec_false Shared00.fact332) (dec_true Shared00.fact334) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact201) (dec_false fact200) (dec_false fact202) (dec_false fact203) (dec_false fact191) (dec_false fact205) (dec_false fact204) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true Shared00.fact329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨Shared00.fact327, Shared00.fact335⟩, realises136⟩
-- 0011011011111100000000000001: helly-mod-double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(Finite TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(Countable TopologyByExample.HellyModDoubleArrow.Space)) ∧ (Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SequentialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) := ⟨fact212, fact214, fact215, fact216, fact217, fact218, fact219, fact210, fact220, fact221, fact222, fact223, fact226, fact228, fact229, fact231, fact233, fact230, fact234, fact237, fact240, fact242, fact245, fact246, fact247, fact248, fact249, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow (TopologyByExample.HellyModDoubleArrow.Space) = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  Core.mk_realises 134233964 (dec_false fact212) (dec_false fact214) (dec_true fact215) (dec_true fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_false fact210) (dec_true fact220) (dec_true fact221) (dec_true fact222) (dec_true fact223) (dec_true fact226) (dec_true fact228) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_false fact230) (dec_false fact234) (dec_false fact237) (dec_false fact240) (dec_false fact242) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HellyModDoubleArrow.Space), inferInstance, ⟨fact224, fact232⟩, realises142⟩
-- 0011011111111100000000000001: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) ∧ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (FrechetUrysohnSpace TopologyByExample.Helly.Space) ∧ (SequentialSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) ∧ (SeqCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.Helly.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space)) ∧ (PreconnectedSpace TopologyByExample.Helly.Space) := ⟨Shared02.fact104, Shared02.fact88, Shared02.fact77, Shared02.fact117, Shared02.fact85, Shared02.fact83, Shared02.fact89, Shared02.fact90, Shared02.fact91, Shared02.fact92, Shared02.fact93, Shared02.fact113, Shared02.fact115, Shared02.fact110, Shared02.fact82, Shared02.fact84, Shared02.fact111, Shared02.fact79, Shared02.fact102, Shared02.fact114, Shared02.fact118, Shared02.fact101, Shared02.fact105, Shared02.fact112, Shared02.fact96, Shared02.fact97, Shared02.fact86, Shared02.fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  Core.mk_realises 134234092 (dec_false Shared02.fact104) (dec_false Shared02.fact88) (dec_true Shared02.fact77) (dec_true Shared02.fact117) (dec_false Shared02.fact85) (dec_true Shared02.fact83) (dec_true Shared02.fact89) (dec_true Shared02.fact90) (dec_true Shared02.fact91) (dec_true Shared02.fact92) (dec_true Shared02.fact93) (dec_true Shared02.fact113) (dec_true Shared02.fact115) (dec_true Shared02.fact110) (dec_false Shared02.fact82) (dec_false Shared02.fact84) (dec_false Shared02.fact111) (dec_false Shared02.fact79) (dec_false Shared02.fact102) (dec_false Shared02.fact114) (dec_false Shared02.fact118) (dec_false Shared02.fact101) (dec_false Shared02.fact105) (dec_false Shared02.fact112) (dec_false Shared02.fact96) (dec_false Shared02.fact97) (dec_false Shared02.fact86) (dec_true Shared02.fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, ⟨Shared02.fact78, Shared02.fact98⟩, realises144⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
