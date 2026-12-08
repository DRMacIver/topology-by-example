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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.LexicographicSquare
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
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)
private noncomputable abbrev sp1 := TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)
private noncomputable abbrev sp2 := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)
private noncomputable abbrev sp3 := (TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)
private noncomputable abbrev sp4 := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)
private noncomputable abbrev sp5 := (TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev sp6 := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)
private noncomputable abbrev sp7 := ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)
private theorem fact0 : ¬(Finite (sp6)) :=
  propLogic94 _ _ _ Shared03.fact20 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact25 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact2 : ¬(Countable (sp6)) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact3 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared01.fact152 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact4 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic90 _ _ _ Shared01.fact160 Shared03.fact34 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact30 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact6 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ Shared03.fact12 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact7 : ¬(FirstCountableTopology (sp6)) :=
  propLogic94 _ _ _ Shared03.fact18 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic89 _ _ _ Shared01.fact177 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact9 : ¬(SequentialSpace (sp6)) :=
  propLogic89 _ _ _ Shared01.fact176 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact10 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic89 _ _ _ Shared01.fact167 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact11 : TopologyByExample.RadialSpace (sp6) :=
  propLogic90 _ _ _ Shared01.fact179 Shared03.fact31 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact12 : SeqCompactSpace (sp6) :=
  propLogic90 _ _ _ Shared01.fact184 Shared03.fact8 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic120 _ _ _ Shared03.fact23 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic97 _ _ _ Shared01.fact159 Shared03.fact9 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact27 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact24 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact4 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact26 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact33 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact35 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic94 _ _ _ Shared03.fact17 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact21 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared01.fact153 Shared03.fact3 Shared03.fact29 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact15 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic89 _ _ _ Shared01.fact170 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic89 _ _ _ Shared01.fact161 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact27 : ¬(PreconnectedSpace (sp6)) :=
  have _h56 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  have _h57 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact28 : CompactSpace (sp6) :=
  propLogic90 _ _ _ Shared01.fact153 Shared03.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact29 : T2Space (sp6) :=
  propLogic90 _ _ _ Shared01.fact162 Shared03.fact7 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact30 : ¬(Finite (sp5)) :=
  propLogic62 _ _ _ Shared01.fact54 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact31 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact61 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact32 : ¬(Countable (sp5)) :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact33 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic62 _ _ _ Shared01.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact34 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic60 _ _ _ Shared01.fact212 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact35 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact65 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact36 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ _ Shared01.fact45 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact37 : ¬(FirstCountableTopology (sp5)) :=
  propLogic62 _ _ _ Shared01.fact55 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact38 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact58 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact39 : ¬(SequentialSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact68 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact40 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact46 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact41 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact57 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact42 : ¬(SeqCompactSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact56 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact43 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp5)) :=
  propLogic67 _ _ _ Shared01.fact59 Shared01.fact207 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact44 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic71 _ _ _ Shared01.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact66 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact46 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact60 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact47 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact67 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact69 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact51 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic62 _ _ _ Shared01.fact51 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact52 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact50 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact53 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared01.fact40 Shared01.fact201 Shared01.fact64 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact54 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact48 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact55 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact49 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact56 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact44 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact57 : ¬(PreconnectedSpace (sp5)) :=
  have _h118 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  have _h119 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact58 : CompactSpace (sp5) :=
  propLogic64 _ _ _ Shared01.fact40 Shared01.fact201 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact59 : T2Space (sp5) :=
  propLogic64 _ _ _ Shared01.fact52 Shared01.fact205 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact60 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem fact61 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact62 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem fact63 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h130 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h129 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic9 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) fact62 fact63 h130
  exact h129
private theorem fact65 : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic17 _ _ _ fact61 fact64 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact66 : ¬(Finite (sp3)) :=
  propLogic60 _ _ _ fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact67 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact162 («conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact68 : ¬(Countable (sp3)) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact69 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic62 _ _ _ Shared02.fact153 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact70 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
private theorem fact71 : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact72 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic64 _ _ _ Shared02.fact161 fact71 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact73 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact164 («conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact74 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact75 : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact76 : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic64 _ _ _ Shared02.fact159 fact75 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact77 : ¬(FirstCountableTopology (sp3)) :=
  propLogic62 _ _ _ Shared02.fact166 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact78 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact157 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact79 : ¬(SequentialSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact173 («conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact80 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact160 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact81 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact172 («conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact82 : ¬(SeqCompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact171 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact83 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem fact84 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem fact85 : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic14 _ _ _ fact83 fact84 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact86 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogic47 _ _ _ fact85 fact65 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2))
private theorem fact87 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic66 _ _ _ fact86 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact88 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic71 _ _ _ Shared02.fact152 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact89 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact170 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact90 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact168 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact91 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact154 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact92 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact169 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact93 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact94 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic24 _ _ _ fact62 fact93 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact95 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic39 _ _ _ fact61 fact94 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact96 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic60 _ _ _ fact95 («conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact97 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
private theorem fact98 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic122 _ _ _ _ fact70 fact61 fact97 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic60 _ _ _ fact98 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact100 : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact101 : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic9 _ _ _ fact62 fact100 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact102 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic60 _ _ _ fact101 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact103 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact104 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact105 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic40 _ _ _ fact103 fact104 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact106 : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic123 _ _ _ _ fact105 fact75 fact101 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h3 := h3))
private theorem fact107 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic60 _ _ _ fact106 («conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact108 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic69 _ _ _ _ _ Shared02.fact149 fact83 fact64 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact109 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact163 («conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact110 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact165 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact111 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact158 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact112 : ¬(PreconnectedSpace (sp3)) :=
  have _h216 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  have _h217 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact113 : CompactSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact149 fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact114 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact115 : T2Space (sp3) :=
  propLogic64 _ _ _ Shared02.fact150 fact114 («conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact116 : ¬(Finite (sp4)) :=
  propLogic60 _ _ _ fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact117 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact180 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact118 : ¬(Countable (sp4)) :=
  propLogic3 _ _ fact117 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact119 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic62 _ _ _ Shared01.fact152 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact120 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic64 _ _ _ Shared01.fact160 fact71 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact121 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact182 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact122 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ _ Shared01.fact166 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact123 : ¬(FirstCountableTopology (sp4)) :=
  propLogic62 _ _ _ Shared01.fact165 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact124 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact177 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact125 : ¬(SequentialSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact176 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact126 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact167 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact127 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact128 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact129 : TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact130 : TopologyByExample.RadialSpace (sp4) :=
  propLogic64 _ _ _ Shared01.fact179 fact129 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact131 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact132 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact133 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic23 _ _ _ fact131 fact132 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact134 : SeqCompactSpace (sp4) :=
  propLogic64 _ _ _ Shared01.fact184 fact133 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact135 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic66 _ _ _ fact86 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact136 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact137 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact138 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic15 _ _ fact137 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact139 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic67 _ _ _ Shared01.fact159 fact138 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact140 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact183 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact141 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact178 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact142 : CompletelyNormalSpace (sp4) :=
  propLogic64 _ _ _ Shared01.fact155 fact137 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact143 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact181 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact144 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic60 _ _ _ fact95 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic60 _ _ _ fact98 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact146 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic60 _ _ _ fact101 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact147 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic60 _ _ _ fact106 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact148 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic69 _ _ _ _ _ Shared01.fact153 fact83 fact64 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact149 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact169 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact150 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact170 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact151 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic62 _ _ _ Shared01.fact161 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact152 : ¬(PreconnectedSpace (sp4)) :=
  have _h298 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  have _h299 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact153 : CompactSpace (sp4) :=
  propLogic64 _ _ _ Shared01.fact153 fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact154 : T2Space (sp4) :=
  propLogic64 _ _ _ Shared01.fact162 fact114 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact155 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_weightAtMostContinuum
private theorem fact156 : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact157 : ¬(SecondCountableTopology (sp2)) :=
  have _h309 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic68 _ _ fact156 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact158 : ¬(Finite (sp2)) :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact159 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_countableChainCondition
private theorem fact160 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic8 _ _ fact159 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact161 : ¬(Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact162 : ¬(Countable (sp2)) :=
  have _h317 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h318 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic62 _ _ _ fact161 («conditional_rule.product-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact163 : CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.compactSpace
private theorem fact164 : T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.t2Space
private theorem fact165 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) :=
  propLogic49 _ _ _ _ fact163 fact164 fact155 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h3 := h3))
private theorem fact166 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  have _h323 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h324 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic62 _ _ _ fact165 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact167 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  have _h327 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h328 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic62 _ _ _ fact155 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact168 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic8 _ _ fact159 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact169 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic24 _ _ _ fact163 fact168 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact170 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h335 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h336 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic62 _ _ _ fact169 («conditional_rule.product-metrizable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact171 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have _h339 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic68 _ _ fact160 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact172 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h342 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic68 _ _ fact159 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact173 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic10 _ _ _ _ fact163 fact164 fact165 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact174 : ¬(FirstCountableTopology (sp2)) :=
  have _h347 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic68 _ _ fact173 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact175 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.fSpace
private theorem fact176 : ¬(Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact177 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic55 _ _ _ _ _ fact175 fact163 fact164 fact176 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h4 := h4))
private theorem fact178 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic11 _ _ _ fact177 fact164 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact179 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic12 _ _ _ _ fact163 fact164 fact178 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact180 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  have _h359 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h360 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic72 _ _ _ fact179 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact181 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)))
private theorem fact182 : CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic5 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact183 : ¬(SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic9 _ _ _ fact182 fact178 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact184 : ¬(SequentialSpace (sp2)) :=
  have _h368 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h369 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic72 _ _ _ fact183 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact185 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact186 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  have _h374 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h375 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic72 _ _ _ fact185 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact187 : TopologyByExample.ContainsBetaNat (sp2) :=
  have _h379 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h380 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic124 _ _ _ fact177 («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact188 : T2Space (sp2) :=
  propLogic40 _ _ _ fact164 Shared01.fact52 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact189 : ¬(SeqCompactSpace (sp2)) :=
  propLogic11 _ _ _ fact187 fact188 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)))
private theorem fact190 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic14 _ _ _ fact163 fact164 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact191 : CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact192 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic58 _ _ _ _ fact175 fact191 fact164 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact193 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp2)) :=
  have _h392 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h393 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic67 _ _ _ fact192 Shared01.fact59 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact194 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic24 _ _ _ fact182 fact173 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact195 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h398 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic68 _ _ fact194 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact196 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact197 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic6 _ _ _ fact164 fact196 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact198 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  have _h405 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h406 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic72 _ _ _ fact197 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact199 : ¬(CompletelyNormalSpace (sp2)) :=
  have _h409 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic68 _ _ fact196 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact200 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact201 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h414 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h415 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic72 _ _ _ fact200 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact202 : ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic5 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact203 : PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.preconnectedSpace
private theorem fact204 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact205 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic24 _ _ _ fact203 fact204 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact206 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic54 _ _ _ _ fact202 fact164 fact205 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact207 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h426 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h427 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic62 _ _ _ fact206 («conditional_rule.product-scattered» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact208 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h430 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h431 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic62 _ _ _ fact205 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact209 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic8 _ _ fact159 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact210 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic9 _ _ _ fact203 fact209 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact211 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h438 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic68 _ _ fact210 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact212 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h441 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h442 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic61 _ _ _ Shared01.fact50 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := by
  have h446 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineHighWeightRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
  have h445 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) fact196 h446
  exact h445
private theorem fact214 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h447 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h448 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic73 _ _ _ _ _ fact163 fact213 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact215 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h451 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h452 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic62 _ _ _ fact168 («conditional_rule.product-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact216 : T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact217 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic31 _ _ _ fact216 fact192 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h2 := h2))
private theorem fact218 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact169 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact219 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic56 _ _ _ fact217 fact218 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact220 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact221 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic8 _ _ fact220 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact222 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h467 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h468 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic62 _ _ _ fact221 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact223 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  have _h471 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  have _h472 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  propLogic62 _ _ _ fact220 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact224 : PreconnectedSpace (sp2) :=
  propLogic40 _ _ _ fact203 Shared01.fact42 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact225 : CompactSpace (sp2) :=
  propLogic40 _ _ _ fact163 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact226 : ¬(Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ Shared01.fact61 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact227 : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ Shared01.fact61 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact228 : ¬(SecondCountableTopology (sp7)) :=
  propLogic88 _ _ fact227 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact229 : ¬(Finite (sp7)) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact230 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic88 _ _ Shared01.fact61 («conditional_rule.countable-power-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact231 : ¬(Countable (sp7)) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact232 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic5 _ _ Shared01.fact38 (fun _ ↦ «conditional_rule.countable-power-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact233 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (sp7)))
private theorem fact234 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic5 _ _ Shared01.fact43 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact235 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic88 _ _ Shared01.fact65 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact236 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic74 _ _ Shared01.fact45 («conditional_rule.countable-power-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact237 : ¬(FirstCountableTopology (sp7)) :=
  propLogic88 _ _ Shared01.fact55 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact238 : CompactSpace (sp7) :=
  propLogic78 _ _ Shared01.fact40 («conditional_rule.countable-power-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact239 : T2Space (sp7) :=
  propLogic78 _ _ Shared01.fact52 («conditional_rule.countable-power-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact240 : ¬(SeqCompactSpace (sp7)) :=
  propLogic88 _ _ Shared01.fact56 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact241 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic12 _ _ _ _ fact238 fact239 fact240 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (sp7)))
private theorem fact242 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic3 _ _ fact241 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact243 : CountablyCompactSpace (sp7) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp7)))
private theorem fact244 : ¬(SequentialSpace (sp7)) :=
  propLogic9 _ _ _ fact243 fact240 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (sp7)))
private theorem fact245 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp7)))
private theorem fact246 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h519 : Nontrivial TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nontrivial
  propLogic91 _ («conditional_rule.countable-power-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact247 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic74 _ _ Shared01.fact66 («conditional_rule.countable-power-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact248 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic74 _ _ Shared01.fact41 («conditional_rule.countable-power-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact249 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic6 _ _ _ fact239 fact248 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact250 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (sp7)))
private theorem fact251 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ Shared01.fact51 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact252 : ¬(Subsingleton TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ fact251 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact253 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic82 _ _ fact252 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic88 _ _ Shared01.fact69 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact255 : ¬(TotallyDisconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic24 _ _ _ Shared01.fact42 fact251 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact256 : ¬(TotallySeparatedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ fact255 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact257 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic88 _ _ fact256 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact258 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic39 _ _ _ fact239 fact257 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp7)))
private theorem fact259 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic14 _ _ _ Shared01.fact40 Shared01.fact52 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact260 : CompletelyRegularSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact261 : CompletelyRegularSpace (sp7) :=
  propLogic78 _ _ fact260 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact262 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic18 _ _ _ _ fact261 fact239 fact246 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h554 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (CompletelyNormalSpace (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp7))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp7))
  have h553 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) fact248 h554
  exact h553
private theorem fact264 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic8 _ _ fact236 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp7)))
private theorem fact265 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic6 _ _ _ fact234 fact233 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (sp7)))
private theorem fact266 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic8 _ _ fact265 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp7)))
private theorem fact267 : PreconnectedSpace (sp7) :=
  propLogic78 _ _ Shared01.fact42 («conditional_rule.countable-power-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact268 : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h566 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact269 : ¬(SecondCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 _ _ Shared00.fact42 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact270 : ¬(SecondCountableTopology (sp0)) :=
  propLogic86 _ _ _ _ _ Shared00.fact56 fact268 fact269 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact271 : ¬(Finite (sp0)) :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact272 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic86 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact59 («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact273 : ¬(Countable (sp0)) :=
  propLogic3 _ _ fact272 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact274 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic125 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact29 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact275 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic126 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact39 fact71 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact276 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic86 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact62 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact277 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic125 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact43 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact278 : ¬(FirstCountableTopology (sp0)) :=
  propLogic125 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact42 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact279 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic125 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact54 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact280 : ¬(SequentialSpace (sp0)) :=
  propLogic86 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact53 («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact281 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic125 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact44 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact282 : TopologyByExample.RadialSpace (sp0) :=
  propLogic126 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact58 fact129 («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact283 : SeqCompactSpace (sp0) :=
  propLogic126 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact65 fact133 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact284 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic127 _ _ _ _ _ Shared00.fact56 fact268 fact86 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact285 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic128 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact38 fact138 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact286 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic86 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact63 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact287 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic86 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact57 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact288 : CompletelyNormalSpace (sp0) :=
  propLogic129 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact33 fact137 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact289 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic86 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact60 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact290 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic69 _ _ _ _ _ Shared00.fact56 fact268 fact95 («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ _ _ Shared00.fact56 fact268 fact98 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact292 : T2Space (sp0) :=
  propLogic126 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact34 fact114 («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact293 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ fact94 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact294 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic69 _ _ _ _ _ Shared00.fact56 fact268 fact293 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact295 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic39 _ _ _ fact292 fact294 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact296 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic130 _ _ _ _ _ Shared00.fact56 fact268 fact106 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact297 : PreconnectedSpace (sp0) :=
  propLogic129 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact37 fact62 («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact298 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic69 _ _ _ _ _ Shared00.fact56 fact268 fact63 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h627 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (PreconnectedSpace (sp0)) → (LocallyConnectedSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : PreconnectedSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp0))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp0))
  have h622 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (PreconnectedSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (LocallyConnectedSpace (sp0)) fact297 fact298 h627
  exact h622
private theorem fact300 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic8 _ _ fact277 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact301 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic125 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact47 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact302 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic125 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact40 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact303 : CompactSpace (sp0) :=
  propLogic129 _ _ _ _ _ Shared00.fact56 fact268 Shared00.fact31 fact83 («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact304 : ¬(SecondCountableTopology (sp1)) :=
  propLogic121 _ _ _ _ _ fact268 Shared02.fact129 Shared02.fact144 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact305 : ¬(Finite (sp1)) :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact306 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic121 _ _ _ _ _ fact268 Shared02.fact129 Shared02.fact118 («conditional_rule.wedge-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact307 : ¬(Countable (sp1)) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact308 : Cardinal.mk TopologyByExample.SineInsertionConstruction.Space ≤ Cardinal.continuum :=
  propLogic45 _ _ _ _ fact83 fact114 fact127 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact309 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic131 _ _ _ _ _ fact268 Shared02.fact129 fact308 Shared02.fact110 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact310 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic132 _ _ _ _ _ fact268 Shared02.fact129 fact71 Shared02.fact146 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact311 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic121 _ _ _ _ _ fact268 Shared02.fact129 Shared02.fact138 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact312 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic133 _ _ _ _ _ fact268 Shared02.fact129 Shared02.fact117 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact313 : FirstCountableTopology (sp1) :=
  propLogic131 _ _ _ _ _ fact268 Shared02.fact129 fact127 Shared02.fact120 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact314 : FrechetUrysohnSpace (sp1) :=
  propLogic131 _ _ _ _ _ fact268 Shared02.fact129 fact128 Shared02.fact121 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact315 : SequentialSpace (sp1) :=
  propLogic132 _ _ _ _ _ fact268 Shared02.fact129 fact131 Shared02.fact122 («conditional_rule.wedge-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact316 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact317 : TopologyByExample.CountablyTightSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact318 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic131 _ _ _ _ _ fact268 Shared02.fact129 fact317 Shared02.fact123 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact319 : TopologyByExample.RadialSpace (sp1) :=
  propLogic132 _ _ _ _ _ fact268 Shared02.fact129 fact129 Shared02.fact141 («conditional_rule.wedge-radial» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact320 : SeqCompactSpace (sp1) :=
  propLogic132 _ _ _ _ _ fact268 Shared02.fact129 fact133 Shared02.fact145 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact321 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic134 _ _ _ _ _ fact268 Shared02.fact129 fact86 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact322 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic135 _ _ _ _ _ fact268 Shared02.fact129 fact138 Shared02.fact116 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact323 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic121 _ _ _ _ _ fact268 Shared02.fact129 Shared02.fact140 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact324 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact325 : TopologyByExample.HereditarilyParacompactSpace (sp1) :=
  propLogic132 _ _ _ _ _ fact268 Shared02.fact129 fact324 Shared02.fact131 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact326 : CompletelyNormalSpace (sp1) :=
  propLogic131 _ _ _ _ _ fact268 Shared02.fact129 fact137 Shared02.fact114 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact327 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic121 _ _ _ _ _ fact268 Shared02.fact129 Shared02.fact132 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact328 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic100 _ _ _ _ _ fact268 Shared02.fact129 fact95 («conditional_rule.wedge-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic100 _ _ _ _ _ fact268 Shared02.fact129 fact98 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact330 : T2Space (sp1) :=
  propLogic132 _ _ _ _ _ fact268 Shared02.fact129 fact114 Shared02.fact127 («conditional_rule.wedge-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact331 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic100 _ _ _ _ _ fact268 Shared02.fact129 fact293 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact332 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic39 _ _ _ fact330 fact331 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact333 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic136 _ _ _ _ _ fact268 Shared02.fact129 fact106 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact334 : PreconnectedSpace (sp1) :=
  propLogic131 _ _ _ _ _ fact268 Shared02.fact129 fact62 Shared02.fact115 («conditional_rule.wedge-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact335 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic100 _ _ _ _ _ fact268 Shared02.fact129 fact63 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h701 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (PreconnectedSpace (sp1)) → (LocallyConnectedSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : PreconnectedSpace (sp1) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp1))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp1))
  have h696 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (PreconnectedSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (LocallyConnectedSpace (sp1)) fact334 fact335 h701
  exact h696
private theorem fact337 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic8 _ _ fact312 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact338 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact268 Shared02.fact129 Shared02.fact126 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact339 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact268 Shared02.fact129 Shared02.fact119 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact340 : CompactSpace (sp1) :=
  propLogic131 _ _ _ _ _ fact268 Shared02.fact129 fact83 Shared02.fact112 («conditional_rule.wedge-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact341 : ¬(Countable TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic3 _ _ Shared03.fact64 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
-- 0001000000011100000000000000: sum(lexicographic-cube-kappa, alexandroff-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) := ⟨fact0, fact2, fact3, fact4, fact5, fact1, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)) = (fun i ↦ (14344 : Nat).testBit i.val) :=
  Core.mk_realises 14344 (dec_false fact0) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact1) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)), inferInstance, ⟨fact28, fact29⟩, realises8⟩
-- 0000000000000010000000000000: sum(beta-half-line-identified-pair, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact30, fact32, fact33, fact34, fact35, fact31, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (16384 : Nat).testBit i.val) :=
  Core.mk_realises 16384 (dec_false fact30) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact31) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact58, fact59⟩, realises15⟩
-- 0001001000000110000000000000: sum(measure-algebra-stone-space, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact66, fact68, fact69, fact72, fact73, fact67, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact87, fact88, fact89, fact90, fact91, fact92, fact96, fact99, fact102, fact107, fact108, fact109, fact110, fact111, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (24648 : Nat).testBit i.val) :=
  Core.mk_realises 24648 (dec_false fact66) (dec_false fact68) (dec_false fact69) (dec_true fact72) (dec_false fact73) (dec_false fact67) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_true fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact96) (dec_false fact99) (dec_false fact102) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact113, fact115⟩, realises20⟩
-- 0001000000011100010000000000: sum(lexicographic-cube-kappa, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact116, fact118, fact119, fact120, fact121, fact117, fact122, fact123, fact124, fact125, fact126, fact130, fact134, fact135, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (145416 : Nat).testBit i.val) :=
  Core.mk_realises 145416 (dec_false fact116) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_false fact121) (dec_false fact117) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact130) (dec_true fact134) (dec_true fact135) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact153, fact154⟩, realises23⟩
-- 0000000000000010000000000001: product(beta-half-line-high-weight-remainder, beta-half-line-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(Finite ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) := ⟨fact158, fact162, fact166, fact167, fact170, fact171, fact172, fact174, fact181, fact184, fact186, fact180, fact189, fact193, fact187, fact195, fact198, fact199, fact201, fact207, fact208, fact211, fact212, fact214, fact215, fact222, fact223, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  Core.mk_realises 134234112 (dec_false fact158) (dec_false fact162) (dec_false fact166) (dec_false fact167) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact174) (dec_false fact181) (dec_false fact184) (dec_false fact186) (dec_false fact180) (dec_false fact189) (dec_false fact193) (dec_true fact187) (dec_false fact195) (dec_false fact198) (dec_false fact199) (dec_false fact201) (dec_false fact207) (dec_false fact208) (dec_false fact211) (dec_false fact212) (dec_false fact214) (dec_false fact215) (dec_false fact222) (dec_false fact223) (dec_true fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), inferInstance, ⟨fact225, fact188⟩, realises143⟩
-- 0001000000000010000000000001: beta-half-line-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := ⟨Shared01.fact54, fact226, Shared01.fact39, Shared01.fact43, Shared01.fact65, Shared01.fact61, Shared01.fact45, Shared01.fact55, Shared01.fact58, Shared01.fact68, Shared01.fact46, Shared01.fact57, Shared01.fact56, Shared01.fact59, Shared01.fact38, Shared01.fact66, Shared01.fact60, Shared01.fact41, Shared01.fact62, Shared01.fact67, Shared01.fact69, Shared01.fact51, Shared01.fact50, Shared01.fact64, Shared01.fact48, Shared01.fact49, Shared01.fact44, Shared01.fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.BetaHalfLineIdentifiedPair.Space) = (fun i ↦ (134234120 : Nat).testBit i.val) :=
  Core.mk_realises 134234120 (dec_false Shared01.fact54) (dec_false fact226) (dec_false Shared01.fact39) (dec_true Shared01.fact43) (dec_false Shared01.fact65) (dec_false Shared01.fact61) (dec_false Shared01.fact45) (dec_false Shared01.fact55) (dec_false Shared01.fact58) (dec_false Shared01.fact68) (dec_false Shared01.fact46) (dec_false Shared01.fact57) (dec_false Shared01.fact56) (dec_false Shared01.fact59) (dec_true Shared01.fact38) (dec_false Shared01.fact66) (dec_false Shared01.fact60) (dec_false Shared01.fact41) (dec_false Shared01.fact62) (dec_false Shared01.fact67) (dec_false Shared01.fact69) (dec_false Shared01.fact51) (dec_false Shared01.fact50) (dec_false Shared01.fact64) (dec_false Shared01.fact48) (dec_false Shared01.fact49) (dec_false Shared01.fact44) (dec_true Shared01.fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineIdentifiedPair.Space), inferInstance, ⟨Shared01.fact40, Shared01.fact52⟩, realises144⟩
-- 0001000000000110000000000001: countable-power(beta-half-line-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(Finite (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Countable (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∀ S : Set (Set (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SequentialSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (TopologyByExample.ContainsBetaNat (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ZeroDimensionalSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ExtremallyDisconnected (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), @OrderTopology (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (PreconnectedSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) := ⟨fact229, fact231, fact233, fact234, fact235, fact230, fact236, fact237, fact242, fact244, fact245, fact241, fact240, fact246, fact232, fact247, fact249, fact248, fact250, fact253, fact254, fact258, fact262, fact263, fact264, fact266, fact265, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) = (fun i ↦ (134242312 : Nat).testBit i.val) :=
  Core.mk_realises 134242312 (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_false fact230) (dec_false fact236) (dec_false fact237) (dec_false fact242) (dec_false fact244) (dec_false fact245) (dec_false fact241) (dec_false fact240) (dec_true fact246) (dec_true fact232) (dec_false fact247) (dec_false fact249) (dec_false fact248) (dec_false fact250) (dec_false fact253) (dec_false fact254) (dec_false fact258) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact266) (dec_false fact265) (dec_true fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242312 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), inferInstance, ⟨fact238, fact239⟩, realises146⟩
-- 0001000000011100010000000001: wedge(connected-lexicographic-cube-kappa, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) := ⟨fact271, fact273, fact274, fact275, fact276, fact272, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact295, fact296, fact299, fact300, fact301, fact302, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (134363144 : Nat).testBit i.val) :=
  Core.mk_realises 134363144 (dec_false fact271) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_false fact272) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact295) (dec_false fact296) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact303, fact292⟩, realises150⟩
-- 0011000111111100110000000001: wedge(arcless-hereditarily-decomposable-continuum, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) := ⟨fact305, fact307, fact309, fact310, fact311, fact306, fact312, fact313, fact314, fact315, fact318, fact319, fact320, fact321, fact322, fact323, fact325, fact326, fact327, fact328, fact329, fact332, fact333, fact336, fact337, fact338, fact339, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430604 : Nat).testBit i.val) :=
  Core.mk_realises 134430604 (dec_false fact305) (dec_false fact307) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_false fact306) (dec_false fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315) (dec_true fact318) (dec_true fact319) (dec_true fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_true fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact332) (dec_false fact333) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430604 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact340, fact330⟩, realises154⟩
-- 0000000000000010000000100001: beta-half-line-high-weight-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := ⟨fact176, fact161, fact165, fact155, fact169, fact160, fact159, fact173, fact219, fact183, fact185, fact179, fact178, fact192, fact177, fact194, fact197, fact196, fact200, fact206, fact205, fact210, fact175, fact213, fact168, fact221, fact220, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow (TopologyByExample.BetaHalfLineHighWeightRemainder.Space) = (fun i ↦ (138428416 : Nat).testBit i.val) :=
  Core.mk_realises 138428416 (dec_false fact176) (dec_false fact161) (dec_false fact165) (dec_false fact155) (dec_false fact169) (dec_false fact160) (dec_false fact159) (dec_false fact173) (dec_false fact219) (dec_false fact183) (dec_false fact185) (dec_false fact179) (dec_false fact178) (dec_false fact192) (dec_true fact177) (dec_false fact194) (dec_false fact197) (dec_false fact196) (dec_false fact200) (dec_false fact206) (dec_false fact205) (dec_false fact210) (dec_true fact175) (dec_false fact213) (dec_false fact168) (dec_false fact221) (dec_false fact220) (dec_true fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (138428416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineHighWeightRemainder.Space), inferInstance, ⟨fact163, fact164⟩, realises156⟩
-- 0001000000000010000000100001: beta-half-line-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(Finite TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) := ⟨Shared03.fact41, fact341, Shared03.fact43, Shared03.fact48, Shared03.fact52, Shared03.fact64, Shared03.fact39, Shared03.fact57, Shared03.fact61, Shared03.fact76, Shared03.fact50, Shared03.fact73, Shared03.fact72, Shared03.fact59, Shared03.fact42, Shared03.fact71, Shared03.fact63, Shared03.fact44, Shared03.fact65, Shared03.fact75, Shared03.fact74, Shared03.fact56, Shared03.fact36, Shared03.fact69, Shared03.fact40, Shared03.fact54, Shared03.fact49, Shared03.fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (TopologyByExample.BetaHalfLineRemainder.Space) = (fun i ↦ (138428424 : Nat).testBit i.val) :=
  Core.mk_realises 138428424 (dec_false Shared03.fact41) (dec_false fact341) (dec_false Shared03.fact43) (dec_true Shared03.fact48) (dec_false Shared03.fact52) (dec_false Shared03.fact64) (dec_false Shared03.fact39) (dec_false Shared03.fact57) (dec_false Shared03.fact61) (dec_false Shared03.fact76) (dec_false Shared03.fact50) (dec_false Shared03.fact73) (dec_false Shared03.fact72) (dec_false Shared03.fact59) (dec_true Shared03.fact42) (dec_false Shared03.fact71) (dec_false Shared03.fact63) (dec_false Shared03.fact44) (dec_false Shared03.fact65) (dec_false Shared03.fact75) (dec_false Shared03.fact74) (dec_false Shared03.fact56) (dec_true Shared03.fact36) (dec_false Shared03.fact69) (dec_false Shared03.fact40) (dec_false Shared03.fact54) (dec_false Shared03.fact49) (dec_true Shared03.fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (138428424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineRemainder.Space), inferInstance, ⟨Shared03.fact37, Shared03.fact38⟩, realises157⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
