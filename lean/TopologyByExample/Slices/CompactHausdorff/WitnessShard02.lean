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
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.StoneCechRemainder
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
import TopologyByExample.Theorems.FortSpaces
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
import TopologyByExample.Theorems.PolishSpacesClassic3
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
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)
private noncomputable abbrev sp1 := (TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)
private noncomputable abbrev sp2 := (TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev sp3 := (TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev sp4 := (TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp5 := (TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)
private noncomputable abbrev sp6 := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev sp7 := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp8 := (TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)
private theorem fact0 : ¬(Finite (sp2)) :=
  propLogic63 _ _ _ Shared03.fact5 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact28 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact3 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared03.fact7 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic61 _ _ _ Shared01.fact211 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ Shared03.fact3 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp2)) :=
  propLogic63 _ _ _ Shared03.fact21 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact25 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact9 : ¬(SequentialSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact40 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact10 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact14 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact11 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact37 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact12 : ¬(SeqCompactSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact36 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact13 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp2)) :=
  propLogic68 _ _ _ Shared03.fact23 Shared01.fact206 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact14 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic93 _ _ _ Shared03.fact6 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact27 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact8 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact29 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact39 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact38 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic63 _ _ _ Shared03.fact20 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact22 : TopologyByExample.FSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact0 Shared01.fact203 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ Shared03.fact1 Shared01.fact200 Shared03.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact4 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact18 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact13 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact27 : ¬(PreconnectedSpace (sp2)) :=
  have _h56 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  have _h57 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact28 : CompactSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact1 Shared01.fact200 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact29 : T2Space (sp2) :=
  propLogic65 _ _ _ Shared03.fact2 Shared01.fact204 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact30 : ¬(Finite (sp3)) :=
  propLogic63 _ _ _ Shared02.fact49 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact31 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact207 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact32 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact33 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared02.fact37 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact34 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic61 _ _ _ Shared01.fact211 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact35 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact53 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact36 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ Shared01.fact201 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact37 : ¬(FirstCountableTopology (sp3)) :=
  propLogic63 _ _ _ Shared02.fact56 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact38 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact43 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact39 : ¬(SequentialSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact63 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact40 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact41 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact61 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact42 : ¬(SeqCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact60 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact43 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp3)) :=
  propLogic68 _ _ _ Shared02.fact50 Shared01.fact206 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact44 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic93 _ _ _ Shared02.fact36 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact52 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact46 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact57 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact47 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact39 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact58 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact62 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact50 : ZeroDimensionalSpace (sp3) :=
  propLogic65 _ _ _ Shared02.fact64 Shared01.fact212 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact51 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic63 _ _ _ Shared02.fact55 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact52 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact48 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact53 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ Shared02.fact38 Shared01.fact200 Shared02.fact59 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact54 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact51 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact55 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact54 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact56 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact44 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact57 : ¬(PreconnectedSpace (sp3)) :=
  have _h118 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h119 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact58 : CompactSpace (sp3) :=
  propLogic65 _ _ _ Shared02.fact38 Shared01.fact200 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact59 : T2Space (sp3) :=
  propLogic65 _ _ _ Shared02.fact40 Shared01.fact204 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact60 : ¬(Finite (sp8)) :=
  propLogic81 _ _ _ Shared03.fact5 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact61 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact28 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact62 : ¬(Countable (sp8)) :=
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp8)))
private theorem fact63 : ¬(Cardinal.mk (sp8) ≤ Cardinal.continuum) :=
  propLogic81 _ _ _ Shared03.fact7 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact64 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic82 _ _ _ Shared03.fact12 Shared03.fact136 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact65 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact66 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic81 _ _ _ Shared03.fact3 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact67 : ¬(FirstCountableTopology (sp8)) :=
  propLogic81 _ _ _ Shared03.fact21 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact68 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact25 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact69 : ¬(SequentialSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact40 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact70 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact14 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact71 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact37 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact72 : ¬(SeqCompactSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact36 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact73 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp8)) :=
  propLogic89 _ _ _ Shared03.fact23 Shared03.fact130 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact74 : TopologyByExample.ContainsBetaNat (sp8) :=
  propLogic88 _ _ _ Shared03.fact6 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact75 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact76 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact27 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact77 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact8 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact78 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact29 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact79 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact39 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact80 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact38 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact81 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic81 _ _ _ Shared03.fact20 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact82 : TopologyByExample.FSpace (sp8) :=
  propLogic82 _ _ _ Shared03.fact0 Shared03.fact127 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact83 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic92 _ _ _ _ _ Shared03.fact1 Shared03.fact113 Shared03.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact84 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact4 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact85 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact18 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact86 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic81 _ _ _ Shared03.fact13 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact87 : ¬(PreconnectedSpace (sp8)) :=
  have _h180 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  have h182 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h182
  have _h181 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h182
    exact (inferInstance))
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact88 : CompactSpace (sp8) :=
  propLogic82 _ _ _ Shared03.fact1 Shared03.fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact89 : T2Space (sp8) :=
  propLogic82 _ _ _ Shared03.fact2 Shared03.fact133 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact90 : ¬(Finite (sp5)) :=
  propLogic63 _ _ _ Shared02.fact49 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact91 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic61 _ _ _ Shared00.fact174 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact92 : ¬(Countable (sp5)) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact93 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared02.fact37 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact94 : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic0 _ _ Shared02.fact64 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact95 : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact96 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic26 _ _ _ Shared02.fact41 fact95 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact97 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic65 _ _ _ fact96 Shared00.fact159 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact98 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact53 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact99 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ Shared00.fact161 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact100 : ¬(FirstCountableTopology (sp5)) :=
  propLogic63 _ _ _ Shared02.fact56 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact101 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact43 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact102 : ¬(SequentialSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact63 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact103 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact104 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact61 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact105 : ¬(SeqCompactSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact60 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact106 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp5)) :=
  propLogic68 _ _ _ Shared02.fact50 Shared00.fact172 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact107 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic93 _ _ _ Shared02.fact36 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact108 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact52 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact109 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact57 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact110 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact39 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact111 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact58 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact112 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact62 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact113 : ZeroDimensionalSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact64 Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact114 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic63 _ _ _ Shared02.fact55 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact115 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact48 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact116 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ Shared02.fact38 Shared00.fact152 Shared02.fact59 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact117 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact51 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact118 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact54 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact119 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact44 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact120 : ¬(PreconnectedSpace (sp5)) :=
  have _h249 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h250 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact121 : CompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact38 Shared00.fact152 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact122 : T2Space (sp5) :=
  propLogic65 _ _ _ Shared02.fact40 Shared00.fact155 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact123 : ¬(Finite (sp0)) :=
  propLogic86 _ _ _ Shared02.fact49 («conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact124 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact184 («conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact125 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact124 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact126 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic86 _ _ _ Shared02.fact37 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact127 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic82 _ _ _ Shared01.fact183 fact96 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact128 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact53 («conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact129 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic82 _ _ _ Shared01.fact181 Shared02.fact42 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact130 : ¬(FirstCountableTopology (sp0)) :=
  propLogic86 _ _ _ Shared02.fact56 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact131 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact43 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact132 : ¬(SequentialSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact63 («conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact133 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact45 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact134 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact61 («conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact135 : ¬(SeqCompactSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact60 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact136 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic89 _ _ _ Shared01.fact189 Shared02.fact50 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact137 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic122 _ _ _ Shared02.fact36 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact138 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact52 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact139 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact57 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact140 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact39 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact141 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact58 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact62 («conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact143 : ZeroDimensionalSpace (sp0) :=
  propLogic82 _ _ _ Shared01.fact199 Shared02.fact64 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact144 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic86 _ _ _ Shared02.fact55 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact145 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact48 («conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact146 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic123 _ _ _ _ _ Shared01.fact171 Shared02.fact38 Shared02.fact59 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact147 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact51 («conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact148 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact54 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact149 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact44 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact150 : ¬(PreconnectedSpace (sp0)) :=
  have _h311 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  have _h312 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact151 : CompactSpace (sp0) :=
  propLogic82 _ _ _ Shared01.fact171 Shared02.fact38 («conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact152 : T2Space (sp0) :=
  propLogic82 _ _ _ Shared01.fact172 Shared02.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact153 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
private theorem fact154 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic53 _ _ fact153 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact155 : ¬(Finite (sp1)) :=
  propLogic63 _ _ _ fact154 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact156 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact184 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact157 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact156 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact158 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
private theorem fact159 : ¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) :=
  propLogic29 _ _ fact158 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact160 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ fact159 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact161 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.weightAtMostContinuum
private theorem fact162 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic65 _ _ _ fact161 Shared01.fact183 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact163 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic29 _ _ fact158 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact164 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic11 _ _ fact163 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact165 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact166 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic63 _ _ _ fact165 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact167 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
private theorem fact168 : ∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact169 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic65 _ _ _ fact168 Shared01.fact181 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact170 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
private theorem fact171 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
private theorem fact172 : ¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic15 _ _ _ _ fact170 fact171 fact159 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact173 : ¬(FirstCountableTopology (sp1)) :=
  propLogic63 _ _ _ fact172 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact174 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic51 _ _ _ _ _ fact170 fact171 fact168 fact159 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (h4 := h4))
private theorem fact175 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic63 _ _ _ fact174 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact176 : CountablyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact177 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic43 _ _ _ fact158 fact171 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact178 : ¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic21 _ _ _ fact176 fact177 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact179 : ¬(SequentialSpace (sp1)) :=
  propLogic63 _ _ _ fact178 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact180 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic38 _ _ fact158 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact181 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic63 _ _ _ fact180 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact182 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic39 _ _ _ _ fact170 fact171 fact177 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact183 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic63 _ _ _ fact182 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact184 : ¬(SeqCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact177 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact185 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic93 _ _ _ fact153 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact186 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic93 _ _ _ fact158 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact187 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic63 _ _ _ fact164 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact188 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic24 _ _ _ fact171 fact163 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact189 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic63 _ _ _ fact188 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact190 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic63 _ _ _ fact163 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact191 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic11 _ _ fact180 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact192 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic63 _ _ _ fact191 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact193 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic44 _ _ _ _ fact170 fact171 fact177 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact194 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic63 _ _ _ fact193 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact195 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
private theorem fact196 : ZeroDimensionalSpace (sp1) :=
  propLogic65 _ _ _ fact195 Shared01.fact199 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact197 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic7 _ _ fact153 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact198 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic6 _ _ _ fact171 fact197 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact199 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic63 _ _ _ fact198 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact200 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact201 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic14 _ _ _ _ fact200 fact171 fact153 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact202 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic63 _ _ _ fact201 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := by
  have h406 : (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CantorCubeContinuum.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
  have h405 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := propLogic11 (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) fact163 h406
  exact h405
private theorem fact204 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ fact170 Shared01.fact171 fact203 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact205 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact185 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact206 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic24 _ _ _ fact161 fact159 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact207 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic11 _ _ fact206 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact208 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact207 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact209 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact206 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact210 : ¬(PreconnectedSpace (sp1)) :=
  have _h419 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  have _h420 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact211 : CompactSpace (sp1) :=
  propLogic65 _ _ _ fact170 Shared01.fact171 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact212 : T2Space (sp1) :=
  propLogic65 _ _ _ fact171 Shared01.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact213 : ¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic40 _ _ _ Shared02.fact38 Shared02.fact60 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact214 : ¬(IndiscreteTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5 _ _ Shared02.fact60 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact215 : ¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic6 _ _ _ Shared02.fact64 fact214 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact216 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic40 _ _ _ fact170 fact177 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact217 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.dyadicSpace
private theorem fact218 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
private theorem fact219 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact220 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ fact219 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact221 : ¬(Finite TopologyByExample.BucketHandle.Space) :=
  propLogic11 _ _ fact220 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact222 : ¬(Finite (sp4)) :=
  propLogic63 _ _ _ fact221 («conditional_rule.sum-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact223 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic61 _ _ _ Shared00.fact195 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact224 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact223 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact225 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact226 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact227 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact228 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact229 : FirstCountableTopology TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact230 : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum :=
  propLogic41 _ _ _ _ fact225 fact227 fact229 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact231 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic65 _ _ _ fact230 Shared00.fact182 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact232 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact233 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic65 _ _ _ fact232 Shared00.fact217 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact234 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic61 _ _ _ Shared00.fact212 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact235 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ Shared00.fact194 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact236 : ¬(FirstCountableTopology (sp4)) :=
  propLogic61 _ _ _ Shared00.fact189 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact237 : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact238 : FrechetUrysohnSpace (sp4) :=
  propLogic65 _ _ _ fact237 Shared00.fact197 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact239 : SequentialSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact240 : SequentialSpace (sp4) :=
  propLogic65 _ _ _ fact239 Shared00.fact198 («conditional_rule.sum-sequential» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact241 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact242 : TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact243 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic65 _ _ _ fact242 Shared00.fact199 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact244 : TopologyByExample.RadialSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact245 : TopologyByExample.RadialSpace (sp4) :=
  propLogic65 _ _ _ fact244 Shared00.fact215 («conditional_rule.sum-radial» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact246 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact247 : SeqCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic26 _ _ _ fact239 fact246 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact248 : SeqCompactSpace (sp4) :=
  propLogic65 _ _ _ fact247 Shared00.fact216 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact249 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact250 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact251 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ fact250 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact252 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space :=
  propLogic23 _ _ _ fact249 fact251 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)) (h2 := h2))
private theorem fact253 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic93 _ _ _ fact252 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact254 : PerfectlyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact255 : CompletelyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact256 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact255 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact257 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic68 _ _ _ fact256 Shared00.fact193 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact258 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic61 _ _ _ Shared00.fact214 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact259 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact260 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic65 _ _ _ fact259 Shared00.fact185 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact261 : CompletelyNormalSpace (sp4) :=
  propLogic65 _ _ _ fact255 Shared00.fact187 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact262 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic61 _ _ _ Shared00.fact211 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact263 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic31 _ _ _ fact228 fact220 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact264 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic63 _ _ _ fact263 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact265 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact266 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
private theorem fact267 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact268 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic17 _ _ _ fact265 fact267 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ fact268 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact270 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact271 : ¬(PreirreducibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ fact270 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact272 : ¬(ExtremallyDisconnected TopologyByExample.BucketHandle.Space) :=
  propLogic21 _ _ _ fact265 fact271 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact273 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic63 _ _ _ fact272 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact274 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact275 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact276 : CompletelyRegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic3 _ _ _ fact274 fact275 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact277 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact278 : ∀ S : Set (Set TopologyByExample.BucketHandle.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact279 : ¬(TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) :=
  propLogic125 _ _ _ _ fact276 fact278 fact272 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (h3 := h3))
private theorem fact280 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic63 _ _ _ fact279 («conditional_rule.sum-f-space» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h544 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h543 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic21 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact265 fact270 h544
  exact h543
private theorem fact282 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ fact225 Shared00.fact184 fact281 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact283 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic61 _ _ _ Shared00.fact203 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact284 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared00.fact204 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact285 : TopologyByExample.EberleinCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic30 _ _ _ fact225 fact226 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact286 : TopologyByExample.CorsonCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact287 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic65 _ _ _ fact286 Shared00.fact183 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact288 : ¬(PreconnectedSpace (sp4)) :=
  have _h557 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h558 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact289 : CompactSpace (sp4) :=
  propLogic65 _ _ _ fact225 Shared00.fact184 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact290 : T2Space (sp4) :=
  propLogic65 _ _ _ fact227 Shared00.fact186 («conditional_rule.sum-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact291 : ¬(SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic69 _ _ Shared01.fact126 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact292 : ¬(SecondCountableTopology (sp6)) :=
  have _h568 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ fact291 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact293 : ¬(Finite (sp6)) :=
  propLogic5 _ _ fact292 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact294 : ¬(Countable (sp6)) :=
  have _h572 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h573 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic63 _ _ _ fact220 («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact295 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic138 _ _ Shared01.fact114 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact296 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic3 _ _ _ fact230 fact295 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2))
private theorem fact297 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic139 _ _ _ _ Shared01.fact129 Shared01.fact127 Shared01.fact130 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact298 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic3 _ _ _ fact232 fact297 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact299 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic69 _ _ Shared01.fact124 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact300 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact301 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h588 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h589 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact300 («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact302 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic138 _ _ Shared01.fact118 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact303 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic3 _ _ _ fact277 fact302 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact304 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)))
private theorem fact305 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic85 _ _ _ Shared01.fact128 Shared01.fact122 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact306 : ¬(FirstCountableTopology (sp6)) :=
  have _h600 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ fact305 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact307 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
private theorem fact308 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h604 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h605 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact307 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact309 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic5 _ _ fact308 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact310 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
private theorem fact311 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic11 _ _ fact310 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact312 : ¬(SequentialSpace (sp6)) :=
  have _h611 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h612 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact311 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact313 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h615 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h616 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact310 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact314 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic0 _ _ Shared01.fact120 (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact315 : SeqCompactSpace (sp6) :=
  propLogic3 _ _ _ fact247 fact314 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact316 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h623 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h624 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic93 _ _ _ fact252 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact317 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic84 _ _ _ Shared01.fact127 Shared01.fact129 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact318 : T2Space (sp6) :=
  propLogic3 _ _ _ fact227 fact317 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact319 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic50 _ _ _ fact318 fact315 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact320 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h633 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ fact299 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact321 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic69 _ _ Shared01.fact123 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact322 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h638 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h639 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact321 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact323 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ fact270 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact324 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic140 _ _ _ _ _ _ _ _ _ fact299 fact249 fact229 fact323 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact325 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic11 _ _ fact310 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact326 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h648 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h649 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact325 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact327 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h652 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h653 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic63 _ _ _ fact263 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact328 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h656 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h657 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic63 _ _ _ fact268 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact329 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h660 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic69 _ _ fact272 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact330 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h663 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h664 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic94 _ _ _ fact279 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact331 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h667 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h668 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic95 _ _ _ _ _ fact225 fact281 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact332 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic138 _ _ Shared01.fact125 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact333 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic141 _ _ Shared01.fact117 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact334 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic24 _ _ _ fact332 fact333 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact335 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h677 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h678 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact334 («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact336 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic138 _ _ Shared01.fact119 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact337 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic21 _ _ _ fact336 fact300 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2))
private theorem fact338 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h685 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h686 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact337 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact339 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic5 _ _ fact307 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact340 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic5 _ _ fact339 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact341 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h693 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h694 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact340 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact342 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic138 _ _ Shared01.fact128 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact343 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic18 _ _ _ fact332 fact342 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact344 : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic107 _ _ Shared01.fact115 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact345 : ¬(PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic6 _ _ _ fact343 fact344 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact346 : ¬(PreconnectedSpace (sp6)) :=
  have _h705 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h706 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact345 («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact347 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic83 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact348 : CompactSpace (sp6) :=
  propLogic3 _ _ _ fact225 fact347 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact349 : ¬(SecondCountableTopology (sp7)) :=
  have _h714 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ Shared02.fact205 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact350 : ¬(Finite (sp7)) :=
  propLogic5 _ _ fact349 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact351 : ¬(Countable (sp7)) :=
  have _h718 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h719 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ fact220 («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact352 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic3 _ _ _ fact230 Shared02.fact174 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact353 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic3 _ _ _ fact232 Shared02.fact206 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact354 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h726 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h727 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared02.fact182 («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact355 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic3 _ _ _ fact277 Shared02.fact188 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact356 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp7)))
private theorem fact357 : ¬(FirstCountableTopology (sp7)) :=
  have _h734 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ Shared02.fact196 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact358 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  have _h738 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h739 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared02.fact204 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact359 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact360 : SequentialSpace (sp7) :=
  propLogic64 _ _ _ _ _ _ _ _ _ fact225 fact227 fact229 Shared02.fact190 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact361 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic66 _ _ _ _ _ _ _ fact225 fact227 fact242 Shared02.fact191 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact362 : SeqCompactSpace (sp7) :=
  propLogic3 _ _ _ fact247 Shared02.fact197 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact363 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h749 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h750 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic93 _ _ _ fact252 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact364 : T2Space (sp7) :=
  propLogic3 _ _ _ fact227 Shared02.fact178 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact365 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic50 _ _ _ fact364 fact362 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7)))
private theorem fact366 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h757 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ Shared02.fact203 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact367 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  have _h760 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h761 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared02.fact199 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact368 : ¬(CompletelyNormalSpace (sp7)) :=
  have _h764 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ Shared02.fact176 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact369 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h767 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h768 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared02.fact200 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact370 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h771 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h772 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ fact263 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h775 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h776 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ fact268 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact372 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h779 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic69 _ _ fact272 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact373 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h782 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h783 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic94 _ _ _ fact279 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact374 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h786 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h787 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic95 _ _ _ _ _ fact225 fact281 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact375 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h790 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h791 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared02.fact181 («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact376 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  have _h794 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h795 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared02.fact192 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact377 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  have _h798 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h799 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared02.fact187 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact378 : ¬(PreconnectedSpace (sp7)) :=
  have _h802 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h803 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared02.fact184 («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact379 : CompactSpace (sp7) :=
  propLogic3 _ _ _ fact225 Shared02.fact175 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
-- 0000000000000010000000100000: sum(beta-half-line-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact0, fact2, fact3, fact4, fact5, fact1, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  Core.mk_realises 4210688 (dec_false fact0) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact1) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact28, fact29⟩, realises2⟩
-- 0000000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact30, fact32, fact33, fact34, fact35, fact31, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  Core.mk_realises 1064960 (dec_false fact30) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact31) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact58, fact59⟩, realises4⟩
-- 0001000000000010000000100000: sum(beta-half-line-remainder, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) := ⟨fact60, fact62, fact63, fact64, fact65, fact61, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  Core.mk_realises 4210696 (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_false fact65) (dec_false fact61) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), inferInstance, ⟨fact88, fact89⟩, realises60⟩
-- 0001000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact90, fact92, fact93, fact97, fact98, fact91, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  Core.mk_realises 1064968 (dec_false fact90) (dec_false fact92) (dec_false fact93) (dec_true fact97) (dec_false fact98) (dec_false fact91) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact121, fact122⟩, realises62⟩
-- 0001001000000010000010000000: sum(measure-algebra-stone-space, beta-nat-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) := ⟨fact123, fact125, fact126, fact127, fact128, fact124, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  Core.mk_realises 1065032 (dec_false fact123) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact124) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), inferInstance, ⟨fact151, fact152⟩, realises79⟩
-- 0001001000000110000010000000: sum(cantor-cube-continuum, measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) := ⟨fact155, fact157, fact160, fact162, fact166, fact156, fact169, fact173, fact175, fact179, fact181, fact183, fact184, fact185, fact186, fact187, fact189, fact190, fact192, fact194, fact196, fact199, fact202, fact204, fact205, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  Core.mk_realises 1073224 (dec_false fact155) (dec_false fact157) (dec_false fact160) (dec_true fact162) (dec_false fact166) (dec_false fact156) (dec_true fact169) (dec_false fact173) (dec_false fact175) (dec_false fact179) (dec_false fact181) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_true fact186) (dec_false fact187) (dec_false fact189) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_true fact196) (dec_false fact199) (dec_false fact202) (dec_false fact204) (dec_false fact205) (dec_false fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact211, fact212⟩, realises83⟩
-- 0001011000000010000010000000: beta-nat-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space)) := ⟨Shared02.fact49, fact213, Shared02.fact37, fact96, Shared02.fact53, Shared02.fact41, Shared02.fact42, Shared02.fact56, Shared02.fact43, Shared02.fact63, Shared02.fact45, Shared02.fact61, Shared02.fact60, Shared02.fact50, Shared02.fact36, Shared02.fact52, Shared02.fact57, Shared02.fact39, Shared02.fact58, Shared02.fact62, Shared02.fact64, Shared02.fact55, Shared02.fact48, Shared02.fact59, Shared02.fact51, Shared02.fact54, Shared02.fact44, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.BetaNatIdentifiedPair.Space) = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  Core.mk_realises 1065064 (dec_false Shared02.fact49) (dec_false fact213) (dec_false Shared02.fact37) (dec_true fact96) (dec_false Shared02.fact53) (dec_true Shared02.fact41) (dec_true Shared02.fact42) (dec_false Shared02.fact56) (dec_false Shared02.fact43) (dec_false Shared02.fact63) (dec_false Shared02.fact45) (dec_false Shared02.fact61) (dec_false Shared02.fact60) (dec_false Shared02.fact50) (dec_true Shared02.fact36) (dec_false Shared02.fact52) (dec_false Shared02.fact57) (dec_false Shared02.fact39) (dec_false Shared02.fact58) (dec_false Shared02.fact62) (dec_true Shared02.fact64) (dec_false Shared02.fact55) (dec_false Shared02.fact48) (dec_false Shared02.fact59) (dec_false Shared02.fact51) (dec_false Shared02.fact54) (dec_false Shared02.fact44) (dec_false fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaNatIdentifiedPair.Space), inferInstance, ⟨Shared02.fact38, Shared02.fact40⟩, realises84⟩
-- 0001011000000110000010001000: cantor-cube-continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(Finite TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space)) := ⟨fact154, fact216, fact159, fact161, fact165, fact167, fact168, fact172, fact174, fact178, fact180, fact182, fact177, fact153, fact158, fact164, fact188, fact163, fact191, fact193, fact195, fact198, fact201, fact203, fact217, fact207, fact206, fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow (TopologyByExample.CantorCubeContinuum.Space) = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  Core.mk_realises 17850472 (dec_false fact154) (dec_false fact216) (dec_false fact159) (dec_true fact161) (dec_false fact165) (dec_true fact167) (dec_true fact168) (dec_false fact172) (dec_false fact174) (dec_false fact178) (dec_false fact180) (dec_false fact182) (dec_false fact177) (dec_true fact153) (dec_true fact158) (dec_false fact164) (dec_false fact188) (dec_false fact163) (dec_false fact191) (dec_false fact193) (dec_true fact195) (dec_false fact198) (dec_false fact201) (dec_false fact203) (dec_true fact217) (dec_false fact207) (dec_false fact206) (dec_false fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeContinuum.Space), inferInstance, ⟨fact170, fact171⟩, realises91⟩
-- 0011000011111100110000000010: sum(bucket-handle, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(Finite ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact222, fact224, fact231, fact233, fact234, fact223, fact235, fact236, fact238, fact240, fact243, fact245, fact248, fact253, fact257, fact258, fact260, fact261, fact262, fact264, fact269, fact273, fact280, fact282, fact283, fact284, fact287, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  Core.mk_realises 67321612 (dec_false fact222) (dec_false fact224) (dec_true fact231) (dec_true fact233) (dec_false fact234) (dec_false fact223) (dec_false fact235) (dec_false fact236) (dec_true fact238) (dec_true fact240) (dec_true fact243) (dec_true fact245) (dec_true fact248) (dec_true fact253) (dec_false fact257) (dec_false fact258) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_false fact264) (dec_false fact269) (dec_false fact273) (dec_false fact280) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact287) (dec_false fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact289, fact290⟩, realises125⟩
-- 0011011000001100000000000000: product(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact293, fact294, fact296, fact298, fact301, fact303, fact304, fact306, fact309, fact312, fact313, fact308, fact315, fact316, fact319, fact320, fact322, fact324, fact326, fact327, fact328, fact329, fact330, fact331, fact335, fact338, fact341, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (12396 : Nat).testBit i.val) :=
  Core.mk_realises 12396 (dec_false fact293) (dec_false fact294) (dec_true fact296) (dec_true fact298) (dec_false fact301) (dec_true fact303) (dec_true fact304) (dec_false fact306) (dec_false fact309) (dec_false fact312) (dec_false fact313) (dec_false fact308) (dec_true fact315) (dec_true fact316) (dec_false fact319) (dec_false fact320) (dec_false fact322) (dec_false fact324) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact335) (dec_false fact338) (dec_false fact341) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact348, fact318⟩, realises152⟩
-- 0011011001101100000000000000: product(bucket-handle, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact359, fact360, fact361, fact358, fact362, fact363, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13932 : Nat).testBit i.val) :=
  Core.mk_realises 13932 (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_true fact353) (dec_false fact354) (dec_true fact355) (dec_true fact356) (dec_false fact357) (dec_false fact359) (dec_true fact360) (dec_true fact361) (dec_false fact358) (dec_true fact362) (dec_true fact363) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13932 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact379, fact364⟩, realises156⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
