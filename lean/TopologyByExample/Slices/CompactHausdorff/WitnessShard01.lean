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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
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
  propLogic91 _ _ _ Shared00.fact22 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact1 : ¬(Countable (sp6)) :=
  propLogic91 _ _ _ Shared00.fact14 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact2 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic83 _ _ _ Shared03.fact113 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact3 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic121 _ _ _ Shared03.fact121 Shared00.fact35 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact31 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact13 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact6 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ _ Shared00.fact12 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact7 : ¬(FirstCountableTopology (sp6)) :=
  propLogic91 _ _ _ Shared00.fact20 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact138 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact9 : ¬(SequentialSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact137 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact10 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact128 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact11 : TopologyByExample.RadialSpace (sp6) :=
  propLogic121 _ _ _ Shared03.fact140 Shared00.fact32 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact12 : SeqCompactSpace (sp6) :=
  propLogic121 _ _ _ Shared03.fact145 Shared00.fact8 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic144 _ _ _ Shared00.fact25 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic123 _ _ _ Shared03.fact120 Shared00.fact9 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact28 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact26 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact4 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact27 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact36 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic91 _ _ _ Shared00.fact19 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact23 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic145 _ _ _ _ _ Shared03.fact114 Shared00.fact3 Shared00.fact30 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact17 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact131 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact122 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := by
  have h56 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition28 : Nonempty TopologyByExample.AlexandroffSquare := by
  have h58 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h58
private theorem fact29 : ¬(PreconnectedSpace (sp6)) :=
  have _h57 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition27
  have _h59 : Nonempty TopologyByExample.AlexandroffSquare := condition28
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact30 : CompactSpace (sp6) :=
  propLogic121 _ _ _ Shared03.fact114 Shared00.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact31 : T2Space (sp6) :=
  propLogic121 _ _ _ Shared03.fact123 Shared00.fact7 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact32 : ¬(Finite (sp5)) :=
  propLogic100 _ _ _ Shared03.fact55 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact33 : ¬(Countable (sp5)) :=
  propLogic100 _ _ _ Shared03.fact49 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact34 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ Shared03.fact41 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact35 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic98 _ _ _ Shared03.fact298 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact36 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact67 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact37 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact48 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact38 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ Shared03.fact47 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact39 : ¬(FirstCountableTopology (sp5)) :=
  propLogic100 _ _ _ Shared03.fact58 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact40 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact60 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact41 : ¬(SequentialSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact59 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact42 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact50 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact43 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact69 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact44 : ¬(SeqCompactSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact64 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact45 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp5)) :=
  propLogic105 _ _ _ Shared03.fact61 Shared03.fact293 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact46 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic108 _ _ _ Shared03.fact40 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact47 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact68 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact48 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact62 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact49 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact43 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact50 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact63 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact70 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact52 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact53 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic100 _ _ _ Shared03.fact54 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact54 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact53 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact55 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared03.fact42 Shared03.fact287 Shared03.fact66 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact56 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact51 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact57 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact52 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact58 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition59 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := by
  have h120 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  exact h120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition60 : Nonempty TopologyByExample.StoneCechUncountable.Space := by
  have h122 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  exact h122
private theorem fact61 : ¬(PreconnectedSpace (sp5)) :=
  have _h121 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  have _h123 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition60
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact62 : CompactSpace (sp5) :=
  propLogic102 _ _ _ Shared03.fact42 Shared03.fact287 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact63 : T2Space (sp5) :=
  propLogic102 _ _ _ Shared03.fact56 Shared03.fact291 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact64 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem fact65 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact66 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem fact67 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h134 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h133 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic5 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) fact66 fact67 h134
  exact h133
private theorem fact69 : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic20 _ _ _ fact65 fact68 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact70 : ¬(Finite (sp3)) :=
  propLogic98 _ _ _ fact69 («conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact71 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem fact72 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
private theorem fact73 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact74 : ¬(Countable TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic15 _ _ _ _ fact71 fact73 fact68 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact75 : ¬(Countable (sp3)) :=
  propLogic98 _ _ _ fact74 («conditional_rule.sum-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact76 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ Shared01.fact165 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact77 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
private theorem fact78 : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact79 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic102 _ _ _ Shared01.fact173 fact78 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact80 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact176 («conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact81 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact174 («conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact82 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact83 : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact84 : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic102 _ _ _ Shared01.fact171 fact83 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact85 : ¬(FirstCountableTopology (sp3)) :=
  propLogic100 _ _ _ Shared01.fact178 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact86 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact169 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact87 : ¬(SequentialSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact185 («conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact88 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact172 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact89 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact184 («conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact90 : ¬(SeqCompactSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact183 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact91 : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic21 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact92 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogic55 _ _ _ fact91 fact69 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2))
private theorem fact93 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic104 _ _ _ fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact94 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic108 _ _ _ Shared01.fact164 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact95 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact182 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact96 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact180 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact97 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact166 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact98 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact181 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact99 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact100 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic11 _ _ _ fact66 fact99 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact101 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic14 _ _ _ fact65 fact100 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact102 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic98 _ _ _ fact101 («conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact103 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
private theorem fact104 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic146 _ _ _ _ fact77 fact65 fact103 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact105 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic98 _ _ _ fact104 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact106 : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact107 : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 _ _ _ fact66 fact106 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact108 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic98 _ _ _ fact107 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact109 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact110 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact111 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic31 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact112 : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic147 _ _ _ _ fact111 fact83 fact107 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h3 := h3))
private theorem fact113 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic98 _ _ _ fact112 («conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact114 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic106 _ _ _ _ _ Shared01.fact161 fact71 fact68 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact115 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact175 («conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact116 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact177 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact117 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact170 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := by
  have h224 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  exact h224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h226 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h226
private theorem fact120 : ¬(PreconnectedSpace (sp3)) :=
  have _h225 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := condition118
  have _h227 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition119
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact121 : CompactSpace (sp3) :=
  propLogic102 _ _ _ Shared01.fact161 fact71 («conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact122 : T2Space (sp3) :=
  propLogic102 _ _ _ Shared01.fact162 fact73 («conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact123 : ¬(Finite (sp4)) :=
  propLogic98 _ _ _ fact69 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact124 : ¬(Countable (sp4)) :=
  propLogic98 _ _ _ fact74 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact125 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ Shared03.fact113 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact126 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic102 _ _ _ Shared03.fact121 fact78 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact127 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact143 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact128 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact141 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact129 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ Shared03.fact127 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact130 : ¬(FirstCountableTopology (sp4)) :=
  propLogic100 _ _ _ Shared03.fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact131 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact138 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact132 : ¬(SequentialSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact137 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact133 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact128 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact134 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact135 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact136 : TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact137 : TopologyByExample.RadialSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact140 fact136 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact138 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact139 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact140 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic28 _ _ _ fact138 fact139 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact141 : SeqCompactSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact145 fact140 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact142 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic104 _ _ _ fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact143 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact144 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact145 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic13 _ _ fact144 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact146 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic105 _ _ _ Shared03.fact120 fact145 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact147 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact144 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact148 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact139 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact149 : CompletelyNormalSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact116 fact144 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact150 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact142 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact151 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic98 _ _ _ fact101 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic98 _ _ _ fact104 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact153 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic98 _ _ _ fact107 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact154 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic98 _ _ _ fact112 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact155 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic106 _ _ _ _ _ Shared03.fact114 fact71 fact68 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact156 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact130 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact157 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact131 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact158 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact122 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact159 : ¬(PreconnectedSpace (sp4)) :=
  have _h306 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition27
  have _h307 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition119
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact160 : CompactSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact114 fact71 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact161 : T2Space (sp4) :=
  propLogic102 _ _ _ Shared03.fact123 fact73 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact162 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_weightAtMostContinuum
private theorem fact163 : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact164 : ¬(Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition165 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := by
  have h318 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
  exact h318
private theorem fact166 : ¬(Finite (sp2)) :=
  have _h319 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h320 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact164 («conditional_rule.product-finite» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact167 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineHighWeightRemainder.not_countableChainCondition
private theorem fact168 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact169 : ¬(Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact170 : ¬(Countable (sp2)) :=
  have _h327 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h328 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact169 («conditional_rule.product-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact171 : CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.compactSpace
private theorem fact172 : T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.t2Space
private theorem fact173 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum) :=
  propLogic12 _ _ _ _ fact171 fact172 fact162 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h3 := h3))
private theorem fact174 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  have _h333 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h334 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact173 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact175 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  have _h337 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h338 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact162 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact176 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact177 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic11 _ _ _ fact171 fact176 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact178 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h345 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h346 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact177 («conditional_rule.product-metrizable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact179 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have _h349 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic64 _ _ fact168 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact180 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h352 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic64 _ _ fact167 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact181 : T1Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact182 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic58 _ _ _ _ fact171 fact181 fact173 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact183 : ¬(FirstCountableTopology (sp2)) :=
  have _h359 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic64 _ _ fact182 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact184 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.fSpace
private theorem fact185 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic21 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact186 : CompletelyRegularSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact187 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic87 _ _ _ _ fact184 fact186 fact172 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact188 : ¬(AlexandrovDiscrete TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact189 : ¬(SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic148 _ _ _ fact187 fact188 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h2 := h2))
private theorem fact190 : ¬(SequentialSpace (sp2)) :=
  have _h373 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h374 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic109 _ _ _ fact189 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact191 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp2)))
private theorem fact192 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic60 _ _ _ _ _ fact184 fact171 fact172 fact164 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (h4 := h4))
private theorem fact193 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic40 _ _ fact192 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact194 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  have _h382 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h383 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic109 _ _ _ fact193 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact195 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic71 _ _ _ fact192 fact172 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact196 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic63 _ _ _ _ fact171 fact172 fact195 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact197 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  have _h390 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h391 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic109 _ _ _ fact196 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact198 : TopologyByExample.ContainsBetaNat (sp2) :=
  have _h395 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h396 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic149 _ _ _ fact192 («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact199 : T2Space (sp2) :=
  propLogic31 _ _ _ fact172 Shared03.fact56 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact200 : ¬(SeqCompactSpace (sp2)) :=
  propLogic71 _ _ _ fact198 fact199 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)))
private theorem fact201 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp2)) :=
  have _h402 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h403 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic105 _ _ _ fact187 Shared03.fact61 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact202 : CountablyCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact203 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic11 _ _ _ fact202 fact182 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact204 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h410 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic64 _ _ fact203 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact205 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic61 _ _ fact192 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact206 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic8 _ _ _ fact172 fact205 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact207 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  have _h417 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h418 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic109 _ _ _ fact206 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact208 : ¬(CompletelyNormalSpace (sp2)) :=
  have _h421 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic64 _ _ fact205 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact209 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact210 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h426 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h427 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic109 _ _ _ fact209 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact211 : ParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact212 : PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := TopologyByExample.BetaHalfLineHighWeightRemainder.preconnectedSpace
private theorem fact213 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact214 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic11 _ _ _ fact212 fact213 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact215 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic59 _ _ _ _ fact211 fact172 fact214 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact216 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h438 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h439 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact215 («conditional_rule.product-scattered» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h442 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h443 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact214 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact218 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact219 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic5 _ _ _ fact212 fact218 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact220 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h450 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic64 _ _ fact219 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact221 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h453 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h454 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic99 _ _ _ Shared03.fact53 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := by
  have h458 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineHighWeightRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)
  have h457 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder) fact205 h458
  exact h457
private theorem fact223 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h459 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h460 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic110 _ _ _ _ _ fact171 fact222 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact224 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h463 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h464 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact176 («conditional_rule.product-dyadic» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact225 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4 _ _ fact189 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact226 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact227 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)))
private theorem fact228 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h473 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h474 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact227 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact229 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  have _h477 : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space := condition165
  have _h478 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition59
  propLogic100 _ _ _ fact226 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact230 : PreconnectedSpace (sp2) :=
  propLogic31 _ _ _ fact212 Shared03.fact44 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact231 : CompactSpace (sp2) :=
  propLogic31 _ _ _ fact171 Shared03.fact42 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) (Y := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact232 : ¬(SecondCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic4 _ _ Shared03.fact48 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact233 : ¬(SecondCountableTopology (sp7)) :=
  propLogic49 _ _ fact232 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact234 : ¬(Finite (sp7)) :=
  propLogic4 _ _ fact233 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact235 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic49 _ _ Shared03.fact48 («conditional_rule.countable-power-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact236 : ¬(Countable (sp7)) :=
  propLogic4 _ _ fact235 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact237 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic1 _ _ Shared03.fact40 (fun _ ↦ «conditional_rule.countable-power-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact238 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic61 _ _ fact237 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (sp7)))
private theorem fact239 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic1 _ _ Shared03.fact45 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact240 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic49 _ _ Shared03.fact67 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact241 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic50 _ _ Shared03.fact47 («conditional_rule.countable-power-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact242 : ¬(FirstCountableTopology (sp7)) :=
  propLogic49 _ _ Shared03.fact58 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact243 : CompactSpace (sp7) :=
  propLogic46 _ _ Shared03.fact42 («conditional_rule.countable-power-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact244 : T2Space (sp7) :=
  propLogic46 _ _ Shared03.fact56 («conditional_rule.countable-power-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact245 : ¬(SeqCompactSpace (sp7)) :=
  propLogic49 _ _ Shared03.fact64 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact246 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic63 _ _ _ _ fact243 fact244 fact245 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (sp7)))
private theorem fact247 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact248 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic40 _ _ fact237 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp7)))
private theorem fact249 : ¬(SequentialSpace (sp7)) :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition250 : Nontrivial TopologyByExample.BetaHalfLineIdentifiedPair.Space := by
  have h521 : Nontrivial TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nontrivial
  exact h521
private theorem fact251 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h522 : Nontrivial TopologyByExample.BetaHalfLineIdentifiedPair.Space := condition250
  propLogic48 _ («conditional_rule.countable-power-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact252 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic50 _ _ Shared03.fact68 («conditional_rule.countable-power-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact253 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic50 _ _ Shared03.fact43 («conditional_rule.countable-power-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact254 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic8 _ _ _ fact244 fact253 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact255 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic4 _ _ fact235 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (sp7)))
private theorem fact256 : ¬(Subsingleton TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ Shared03.fact55 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact257 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic53 _ _ fact256 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact258 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic49 _ _ Shared03.fact71 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact259 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic4 _ _ Shared03.fact54 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact260 : ¬(TotallyDisconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic11 _ _ _ Shared03.fact44 fact259 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact261 : ¬(TotallySeparatedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact262 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic49 _ _ fact261 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact263 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic14 _ _ _ fact244 fact262 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp7)))
private theorem fact264 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic21 _ _ _ Shared03.fact42 Shared03.fact56 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact265 : CompletelyRegularSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact266 : CompletelyRegularSpace (sp7) :=
  propLogic46 _ _ fact265 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact267 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic23 _ _ _ _ fact266 fact244 fact251 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h557 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (CompletelyNormalSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp7))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp7))
  have h556 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) fact253 h557
  exact h556
private theorem fact269 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic3 _ _ fact241 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp7)))
private theorem fact270 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic8 _ _ _ fact239 fact238 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (sp7)))
private theorem fact271 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp7)))
private theorem fact272 : PreconnectedSpace (sp7) :=
  propLogic46 _ _ Shared03.fact44 («conditional_rule.countable-power-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
private theorem fact273 : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h569 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition119
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact274 : ¬(SecondCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic3 _ _ Shared00.fact82 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact275 : ¬(SecondCountableTopology (sp0)) :=
  propLogic119 _ _ _ _ _ Shared00.fact97 fact273 fact274 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact276 : ¬(Finite (sp0)) :=
  propLogic4 _ _ fact275 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact277 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic119 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact100 («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact278 : ¬(Countable (sp0)) :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact279 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic150 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact69 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact280 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic151 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact79 fact78 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact281 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic119 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact103 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact282 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic150 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact83 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact283 : ¬(FirstCountableTopology (sp0)) :=
  propLogic150 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact82 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact284 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic150 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact94 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact285 : ¬(SequentialSpace (sp0)) :=
  propLogic119 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact93 («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact286 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic150 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact84 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact287 : TopologyByExample.RadialSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact99 fact136 («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact288 : SeqCompactSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact106 fact140 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact289 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic152 _ _ _ _ _ Shared00.fact97 fact273 fact92 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact290 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic153 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact78 fact145 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact291 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic119 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact104 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact292 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic119 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact98 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact293 : CompletelyNormalSpace (sp0) :=
  propLogic154 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact73 fact144 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact294 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic119 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact101 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact295 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic106 _ _ _ _ _ Shared00.fact97 fact273 fact101 («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact296 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic106 _ _ _ _ _ Shared00.fact97 fact273 fact104 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact297 : T2Space (sp0) :=
  propLogic151 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact74 fact73 («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact298 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact299 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic106 _ _ _ _ _ Shared00.fact97 fact273 fact298 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact300 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic14 _ _ _ fact297 fact299 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact301 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic155 _ _ _ _ _ Shared00.fact97 fact273 fact112 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact302 : PreconnectedSpace (sp0) :=
  propLogic154 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact77 fact66 («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact303 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic106 _ _ _ _ _ Shared00.fact97 fact273 fact67 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h630 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (PreconnectedSpace (sp0)) → (LocallyConnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : PreconnectedSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp0))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp0))
  have h625 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic5 (PreconnectedSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (LocallyConnectedSpace (sp0)) fact302 fact303 h630
  exact h625
private theorem fact305 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact306 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic150 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact87 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact307 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic150 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact80 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact308 : CompactSpace (sp0) :=
  propLogic154 _ _ _ _ _ Shared00.fact97 fact273 Shared00.fact71 fact71 («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact309 : ¬(SecondCountableTopology (sp1)) :=
  propLogic145 _ _ _ _ _ fact273 Shared03.fact167 Shared03.fact182 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact310 : ¬(Finite (sp1)) :=
  propLogic4 _ _ fact309 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact311 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic145 _ _ _ _ _ fact273 Shared03.fact167 Shared03.fact155 («conditional_rule.wedge-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact312 : ¬(Countable (sp1)) :=
  propLogic4 _ _ fact311 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact313 : Cardinal.mk TopologyByExample.SineInsertionConstruction.Space ≤ Cardinal.continuum :=
  propLogic156 _ _ _ _ fact71 fact134 fact65 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact314 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic157 _ _ _ _ _ fact273 Shared03.fact167 fact313 Shared03.fact147 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact315 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic158 _ _ _ _ _ fact273 Shared03.fact167 fact78 Shared03.fact184 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact316 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic145 _ _ _ _ _ fact273 Shared03.fact167 Shared03.fact176 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact317 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic159 _ _ _ _ _ fact273 Shared03.fact167 Shared03.fact154 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact318 : FirstCountableTopology (sp1) :=
  propLogic157 _ _ _ _ _ fact273 Shared03.fact167 fact134 Shared03.fact157 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact319 : FrechetUrysohnSpace (sp1) :=
  propLogic157 _ _ _ _ _ fact273 Shared03.fact167 fact135 Shared03.fact158 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact320 : SequentialSpace (sp1) :=
  propLogic158 _ _ _ _ _ fact273 Shared03.fact167 fact138 Shared03.fact159 («conditional_rule.wedge-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact321 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact322 : TopologyByExample.CountablyTightSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact323 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic157 _ _ _ _ _ fact273 Shared03.fact167 fact322 Shared03.fact160 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact324 : TopologyByExample.RadialSpace (sp1) :=
  propLogic158 _ _ _ _ _ fact273 Shared03.fact167 fact136 Shared03.fact179 («conditional_rule.wedge-radial» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact325 : SeqCompactSpace (sp1) :=
  propLogic158 _ _ _ _ _ fact273 Shared03.fact167 fact140 Shared03.fact183 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact326 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic160 _ _ _ _ _ fact273 Shared03.fact167 fact92 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact327 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic161 _ _ _ _ _ fact273 Shared03.fact167 fact145 Shared03.fact153 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact328 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic145 _ _ _ _ _ fact273 Shared03.fact167 Shared03.fact178 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact329 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact330 : TopologyByExample.HereditarilyParacompactSpace (sp1) :=
  propLogic158 _ _ _ _ _ fact273 Shared03.fact167 fact329 Shared03.fact169 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact331 : CompletelyNormalSpace (sp1) :=
  propLogic157 _ _ _ _ _ fact273 Shared03.fact167 fact144 Shared03.fact151 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact332 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic145 _ _ _ _ _ fact273 Shared03.fact167 Shared03.fact170 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact333 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic124 _ _ _ _ _ fact273 Shared03.fact167 fact101 («conditional_rule.wedge-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact334 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic124 _ _ _ _ _ fact273 Shared03.fact167 fact104 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact335 : T2Space (sp1) :=
  propLogic158 _ _ _ _ _ fact273 Shared03.fact167 fact73 Shared03.fact164 («conditional_rule.wedge-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact336 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic124 _ _ _ _ _ fact273 Shared03.fact167 fact298 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact337 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic14 _ _ _ fact335 fact336 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact338 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic162 _ _ _ _ _ fact273 Shared03.fact167 fact112 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact339 : PreconnectedSpace (sp1) :=
  propLogic157 _ _ _ _ _ fact273 Shared03.fact167 fact66 Shared03.fact152 («conditional_rule.wedge-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact340 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic124 _ _ _ _ _ fact273 Shared03.fact167 fact67 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h704 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (PreconnectedSpace (sp1)) → (LocallyConnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : PreconnectedSpace (sp1) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp1))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp1))
  have h699 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic5 (PreconnectedSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (LocallyConnectedSpace (sp1)) fact339 fact340 h704
  exact h699
private theorem fact342 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic3 _ _ fact317 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact343 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic159 _ _ _ _ _ fact273 Shared03.fact167 Shared03.fact163 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact344 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic159 _ _ _ _ _ fact273 Shared03.fact167 Shared03.fact156 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact345 : CompactSpace (sp1) :=
  propLogic157 _ _ _ _ _ fact273 Shared03.fact167 fact71 Shared03.fact149 («conditional_rule.wedge-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.LexicographicSquare)))
-- 0001000000011100000000000000: sum(lexicographic-cube-kappa, alexandroff-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)) = (fun i ↦ (14344 : Nat).testBit i.val) :=
  Core.mk_realises 14344 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_true fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffSquare)), inferInstance, ⟨fact30, fact31⟩, realises8⟩
-- 0000000000000010000000000000: sum(beta-half-line-identified-pair, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (16384 : Nat).testBit i.val) :=
  Core.mk_realises 16384 (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_true fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact62, fact63⟩, realises15⟩
-- 0001001000000110000000000000: sum(measure-algebra-stone-space, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact70, fact75, fact76, fact79, fact80, fact81, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact93, fact94, fact95, fact96, fact97, fact98, fact102, fact105, fact108, fact113, fact114, fact115, fact116, fact117, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (24648 : Nat).testBit i.val) :=
  Core.mk_realises 24648 (dec_false fact70) (dec_false fact75) (dec_false fact76) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact102) (dec_false fact105) (dec_false fact108) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact121, fact122⟩, realises20⟩
-- 0001000000011100010000000000: sum(lexicographic-cube-kappa, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact137, fact141, fact142, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (145416 : Nat).testBit i.val) :=
  Core.mk_realises 145416 (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact137) (dec_true fact141) (dec_true fact142) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact160, fact161⟩, realises23⟩
-- 0000000000000010000000000001: product(beta-half-line-high-weight-remainder, beta-half-line-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(Finite ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) := ⟨fact166, fact170, fact174, fact175, fact178, fact179, fact180, fact183, fact191, fact190, fact194, fact197, fact200, fact201, fact198, fact204, fact207, fact208, fact210, fact216, fact217, fact220, fact221, fact223, fact224, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  Core.mk_realises 134234112 (dec_false fact166) (dec_false fact170) (dec_false fact174) (dec_false fact175) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact183) (dec_false fact191) (dec_false fact190) (dec_false fact194) (dec_false fact197) (dec_false fact200) (dec_false fact201) (dec_true fact198) (dec_false fact204) (dec_false fact207) (dec_false fact208) (dec_false fact210) (dec_false fact216) (dec_false fact217) (dec_false fact220) (dec_false fact221) (dec_false fact223) (dec_false fact224) (dec_false fact228) (dec_false fact229) (dec_true fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234112 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineHighWeightRemainder.Space) × (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), inferInstance, ⟨fact231, fact199⟩, realises145⟩
-- 0001000000000010000000000001: beta-half-line-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := ⟨Shared03.fact55, Shared03.fact49, Shared03.fact41, Shared03.fact45, Shared03.fact67, Shared03.fact48, Shared03.fact47, Shared03.fact58, Shared03.fact60, Shared03.fact59, Shared03.fact50, Shared03.fact69, Shared03.fact64, Shared03.fact61, Shared03.fact40, Shared03.fact68, Shared03.fact62, Shared03.fact43, Shared03.fact63, Shared03.fact70, Shared03.fact71, Shared03.fact54, Shared03.fact53, Shared03.fact66, Shared03.fact51, Shared03.fact52, Shared03.fact46, Shared03.fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.BetaHalfLineIdentifiedPair.Space) = (fun i ↦ (134234120 : Nat).testBit i.val) :=
  Core.mk_realises 134234120 (dec_false Shared03.fact55) (dec_false Shared03.fact49) (dec_false Shared03.fact41) (dec_true Shared03.fact45) (dec_false Shared03.fact67) (dec_false Shared03.fact48) (dec_false Shared03.fact47) (dec_false Shared03.fact58) (dec_false Shared03.fact60) (dec_false Shared03.fact59) (dec_false Shared03.fact50) (dec_false Shared03.fact69) (dec_false Shared03.fact64) (dec_false Shared03.fact61) (dec_true Shared03.fact40) (dec_false Shared03.fact68) (dec_false Shared03.fact62) (dec_false Shared03.fact43) (dec_false Shared03.fact63) (dec_false Shared03.fact70) (dec_false Shared03.fact71) (dec_false Shared03.fact54) (dec_false Shared03.fact53) (dec_false Shared03.fact66) (dec_false Shared03.fact51) (dec_false Shared03.fact52) (dec_false Shared03.fact46) (dec_true Shared03.fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineIdentifiedPair.Space), inferInstance, ⟨Shared03.fact42, Shared03.fact56⟩, realises146⟩
-- 0001000000000110000000000001: countable-power(beta-half-line-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(Finite (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Countable (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∀ S : Set (Set (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SequentialSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (TopologyByExample.ContainsBetaNat (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ZeroDimensionalSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(ExtremallyDisconnected (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), @OrderTopology (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))) ∧ (PreconnectedSpace (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) := ⟨fact234, fact236, fact238, fact239, fact240, fact235, fact241, fact242, fact247, fact249, fact248, fact246, fact245, fact251, fact237, fact252, fact254, fact253, fact255, fact257, fact258, fact263, fact267, fact268, fact269, fact271, fact270, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) = (fun i ↦ (134242312 : Nat).testBit i.val) :=
  Core.mk_realises 134242312 (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact235) (dec_false fact241) (dec_false fact242) (dec_false fact247) (dec_false fact249) (dec_false fact248) (dec_false fact246) (dec_false fact245) (dec_true fact251) (dec_true fact237) (dec_false fact252) (dec_false fact254) (dec_false fact253) (dec_false fact255) (dec_false fact257) (dec_false fact258) (dec_false fact263) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact271) (dec_false fact270) (dec_true fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242312 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.BetaHalfLineIdentifiedPair.Space)), inferInstance, ⟨fact243, fact244⟩, realises148⟩
-- 0001000000011100010000000001: wedge(connected-lexicographic-cube-kappa, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space))) := ⟨fact276, fact278, fact279, fact280, fact281, fact277, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact300, fact301, fact304, fact305, fact306, fact307, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (134363144 : Nat).testBit i.val) :=
  Core.mk_realises 134363144 (dec_false fact276) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact277) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact300) (dec_false fact301) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_true fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact308, fact297⟩, realises153⟩
-- 0011000111111100110000000001: wedge(arcless-hereditarily-decomposable-continuum, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare))) := ⟨fact310, fact312, fact314, fact315, fact316, fact311, fact317, fact318, fact319, fact320, fact323, fact324, fact325, fact326, fact327, fact328, fact330, fact331, fact332, fact333, fact334, fact337, fact338, fact341, fact342, fact343, fact344, fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430604 : Nat).testBit i.val) :=
  Core.mk_realises 134430604 (dec_false fact310) (dec_false fact312) (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact311) (dec_false fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_true fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact337) (dec_false fact338) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430604 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact345, fact335⟩, realises157⟩
-- 0000000000000010000000100001: beta-half-line-high-weight-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(Finite TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineHighWeightRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineHighWeightRemainder.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) := ⟨fact164, fact169, fact173, fact162, fact177, fact168, fact167, fact182, fact225, fact189, fact193, fact196, fact195, fact187, fact192, fact203, fact206, fact205, fact209, fact215, fact214, fact219, fact184, fact222, fact176, fact227, fact226, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.BetaHalfLineHighWeightRemainder.Space) = (fun i ↦ (138428416 : Nat).testBit i.val) :=
  Core.mk_realises 138428416 (dec_false fact164) (dec_false fact169) (dec_false fact173) (dec_false fact162) (dec_false fact177) (dec_false fact168) (dec_false fact167) (dec_false fact182) (dec_false fact225) (dec_false fact189) (dec_false fact193) (dec_false fact196) (dec_false fact195) (dec_false fact187) (dec_true fact192) (dec_false fact203) (dec_false fact206) (dec_false fact205) (dec_false fact209) (dec_false fact215) (dec_false fact214) (dec_false fact219) (dec_true fact184) (dec_false fact222) (dec_false fact176) (dec_false fact227) (dec_false fact226) (dec_true fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (138428416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineHighWeightRemainder.Space), inferInstance, ⟨fact171, fact172⟩, realises159⟩
-- 0001000000000010000000100001: beta-half-line-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(Finite TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) := ⟨Shared03.fact77, Shared03.fact87, Shared03.fact79, Shared03.fact84, Shared03.fact89, Shared03.fact86, Shared03.fact75, Shared03.fact95, Shared03.fact98, Shared03.fact112, Shared03.fact88, Shared03.fact109, Shared03.fact108, Shared03.fact96, Shared03.fact78, Shared03.fact107, Shared03.fact100, Shared03.fact80, Shared03.fact101, Shared03.fact111, Shared03.fact110, Shared03.fact93, Shared03.fact72, Shared03.fact105, Shared03.fact76, Shared03.fact91, Shared03.fact85, Shared03.fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow (TopologyByExample.BetaHalfLineRemainder.Space) = (fun i ↦ (138428424 : Nat).testBit i.val) :=
  Core.mk_realises 138428424 (dec_false Shared03.fact77) (dec_false Shared03.fact87) (dec_false Shared03.fact79) (dec_true Shared03.fact84) (dec_false Shared03.fact89) (dec_false Shared03.fact86) (dec_false Shared03.fact75) (dec_false Shared03.fact95) (dec_false Shared03.fact98) (dec_false Shared03.fact112) (dec_false Shared03.fact88) (dec_false Shared03.fact109) (dec_false Shared03.fact108) (dec_false Shared03.fact96) (dec_true Shared03.fact78) (dec_false Shared03.fact107) (dec_false Shared03.fact100) (dec_false Shared03.fact80) (dec_false Shared03.fact101) (dec_false Shared03.fact111) (dec_false Shared03.fact110) (dec_false Shared03.fact93) (dec_true Shared03.fact72) (dec_false Shared03.fact105) (dec_false Shared03.fact76) (dec_false Shared03.fact91) (dec_false Shared03.fact85) (dec_true Shared03.fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (138428424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineRemainder.Space), inferInstance, ⟨Shared03.fact73, Shared03.fact74⟩, realises160⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
