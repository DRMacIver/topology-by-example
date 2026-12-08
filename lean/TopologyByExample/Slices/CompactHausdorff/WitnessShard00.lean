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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.CompactHausdorffExamples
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp1 := TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)
private noncomputable abbrev sp2 := TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)
private noncomputable abbrev sp3 := (ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))
private noncomputable abbrev sp4 := (TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp5 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp6 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)
private noncomputable abbrev sp7 := (TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)
private noncomputable abbrev sp8 := (TopologyByExample.AlexandroffSquare) × (ℕ → Bool)
private theorem fact0 : ¬(Finite (sp0)) :=
  propLogic60 _ _ _ Shared01.fact140 («conditional_rule.sum-finite» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact132 («conditional_rule.sum-separable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : ¬(Countable (sp0)) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact3 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic60 _ _ _ Shared01.fact119 («conditional_rule.sum-cardinality-at-most-c» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic60 _ _ _ Shared01.fact118 («conditional_rule.sum-weight-at-most-c» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact148 («conditional_rule.sum-metrizable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic60 _ _ _ Shared01.fact135 («conditional_rule.sum-countable-chain-condition» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp0)) :=
  propLogic60 _ _ _ Shared01.fact145 («conditional_rule.sum-first-countable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact8 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  have _h20 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h21 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared00.fact160 («conditional_rule.product-radial-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact9 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact10 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic62 _ _ _ fact9 («conditional_rule.sum-frechet-urysohn» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact11 : SequentialSpace (sp4) :=
  propLogic63 _ _ _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact4 Shared00.fact146 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact12 : SequentialSpace (sp0) :=
  propLogic64 _ _ _ fact11 Shared01.fact136 («conditional_rule.sum-sequential» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic65 _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact19 Shared00.fact147 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic64 _ _ _ fact13 Shared01.fact137 («conditional_rule.sum-countable-tightness» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic62 _ _ _ fact8 («conditional_rule.sum-radial» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : SeqCompactSpace (sp4) :=
  propLogic40 _ _ _ Shared01.fact22 Shared00.fact153 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact17 : SeqCompactSpace (sp0) :=
  propLogic64 _ _ _ fact16 Shared01.fact134 («conditional_rule.sum-sequentially-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic66 _ _ _ Shared01.fact143 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact19 : T2Space (sp4) :=
  propLogic40 _ _ _ Shared01.fact3 Shared00.fact134 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact20 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic28 _ _ _ fact19 fact16 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact21 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic67 _ _ _ fact20 Shared01.fact129 («conditional_rule.sum-contains-beta-nat» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact149 («conditional_rule.sum-perfectly-normal» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h51 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h52 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared00.fact155 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact24 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic62 _ _ _ fact23 («conditional_rule.sum-hereditarily-paracompact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact25 : ¬(CompletelyNormalSpace (sp4)) :=
  have _h57 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  propLogic68 _ _ Shared00.fact132 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact26 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic62 _ _ _ fact25 («conditional_rule.sum-completely-normal» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact146 («conditional_rule.sum-hereditarily-separable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h64 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h65 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact36 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic62 _ _ _ fact28 («conditional_rule.sum-scattered» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact30 : ZeroDimensionalSpace (sp4) :=
  propLogic40 _ _ _ Shared01.fact8 Shared00.fact163 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact31 : ZeroDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact30 Shared01.fact124 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact32 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic60 _ _ _ Shared01.fact142 («conditional_rule.sum-extremally-disconnected» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact33 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact144 («conditional_rule.sum-f-space» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : CompactSpace (sp4) :=
  propLogic40 _ _ _ Shared01.fact2 Shared00.fact131 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact35 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic69 _ _ _ _ _ fact34 Shared01.fact116 Shared01.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact139 («conditional_rule.sum-dyadic» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h84 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h85 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic60 _ _ _ Shared00.fact148 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact38 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic62 _ _ _ fact37 («conditional_rule.sum-eberlein-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact39 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h90 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h91 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic60 _ _ _ Shared00.fact143 («conditional_rule.product-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact40 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic62 _ _ _ fact39 («conditional_rule.sum-corson-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(PreconnectedSpace (sp0)) :=
  have h96 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h96
  have h97 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  let : Nonempty TopologyByExample.FranklinCompact.Space := h97
  have _h95 : Nonempty (sp4) := inferInstance
  have _h98 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact42 : CompactSpace (sp0) :=
  propLogic64 _ _ _ fact34 Shared01.fact116 («conditional_rule.sum-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact43 : T2Space (sp0) :=
  propLogic64 _ _ _ fact19 Shared01.fact117 («conditional_rule.sum-t2» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact44 : ¬(SecondCountableTopology (sp4)) :=
  have _h106 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic68 _ _ Shared01.fact23 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact45 : ¬(Finite (sp4)) :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact46 : ¬(Countable (sp4)) :=
  have _h110 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h111 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact16 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact47 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic40 _ _ _ Shared01.fact5 Shared00.fact130 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact48 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic40 _ _ _ Shared01.fact37 Shared00.fact162 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact49 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h118 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h119 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact34 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact50 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h122 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic68 _ _ Shared01.fact15 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact51 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h125 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic68 _ _ Shared01.fact10 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact52 : ¬(FirstCountableTopology (sp4)) :=
  have _h128 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  propLogic68 _ _ Shared00.fact152 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact53 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h131 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h132 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic71 _ _ _ Shared01.fact27 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact54 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h135 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic68 _ _ Shared01.fact35 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact55 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h138 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h139 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic72 _ _ _ Shared01.fact30 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact56 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h142 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic68 _ _ Shared01.fact26 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact57 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h145 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h146 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic72 _ _ _ Shared01.fact28 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact58 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h149 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h150 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic73 _ _ _ _ _ Shared01.fact2 Shared01.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact59 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h153 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h154 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact20 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact60 : ¬(PreconnectedSpace (sp4)) :=
  have _h157 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h158 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact61 : ¬(SecondCountableTopology (sp6)) :=
  propLogic62 _ _ _ Shared01.fact23 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact62 : ¬(SecondCountableTopology (sp3)) :=
  have _h164 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ fact61 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact63 : ¬(Finite (sp3)) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact64 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact65 : ¬(Countable (sp3)) :=
  have _h168 : Nonempty (ℕ → Bool) := inferInstance
  have h170 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h170
  have _h169 : Nonempty (sp6) := inferInstance
  propLogic75 _ _ _ fact64 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact66 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact67 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact66 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact68 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic64 _ _ _ Shared01.fact5 Shared02.fact40 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact69 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic76 _ _ _ fact67 fact68 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp6)) (h1 := h1) (h2 := h2))
private theorem fact70 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic5 _ _ Shared00.fact93 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact71 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic64 _ _ _ Shared01.fact37 Shared02.fact80 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact72 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic76 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact73 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact34 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact74 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h187 : Nonempty (ℕ → Bool) := inferInstance
  have h189 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h189
  have _h188 : Nonempty (sp6) := inferInstance
  propLogic77 _ _ _ fact73 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact75 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact15 («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact76 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h194 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ fact75 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact77 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ _ Shared01.fact10 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact78 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h199 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ fact77 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact79 : FirstCountableTopology (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact85 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact80 : FirstCountableTopology (sp6) :=
  propLogic64 _ _ _ Shared01.fact4 Shared02.fact56 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact81 : FirstCountableTopology (sp3) :=
  propLogic76 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact82 : FrechetUrysohnSpace (sp3) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)))
private theorem fact83 : CompactSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact70 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact84 : T2Space (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact90 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact85 : SequentialSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact18 Shared02.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact86 : SequentialSpace (sp3) :=
  propLogic79 _ _ _ _ _ _ _ _ _ fact83 fact84 fact79 fact85 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact87 : SecondCountableTopology (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact84 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact88 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact89 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact90 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact19 Shared02.fact53 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact91 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic80 _ _ _ _ _ _ _ fact83 fact84 fact89 fact90 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact92 : TopologyByExample.RadialSpace (sp3) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact93 : SeqCompactSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact89 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact94 : SeqCompactSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact22 Shared02.fact78 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact95 : SeqCompactSpace (sp3) :=
  propLogic76 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact96 : ¬(Finite (ℕ → Bool)) :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact97 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic31 _ _ _ fact93 fact96 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact98 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h240 : Nonempty (ℕ → Bool) := inferInstance
  have h242 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h242
  have _h241 : Nonempty (sp6) := inferInstance
  propLogic81 _ _ _ fact97 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact99 : T2Space (sp6) :=
  propLogic64 _ _ _ Shared01.fact3 Shared02.fact60 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact100 : T2Space (sp3) :=
  propLogic76 _ _ _ fact84 fact99 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact101 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic28 _ _ _ fact100 fact95 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact102 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact103 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h253 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ fact102 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact104 : T1Space (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact91 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact105 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic82 _ _ Shared00.fact74 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact106 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic83 _ _ _ _ _ _ _ _ _ fact102 fact104 fact79 fact105 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact107 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic6 _ _ _ fact100 fact106 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact108 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact30 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact109 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h266 : Nonempty (ℕ → Bool) := inferInstance
  have h268 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h268
  have _h267 : Nonempty (sp6) := inferInstance
  propLogic84 _ _ _ fact108 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact110 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic82 _ _ Shared00.fact74 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact111 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h273 : Nonempty (ℕ → Bool) := inferInstance
  have h275 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h275
  have _h274 : Nonempty (sp6) := inferInstance
  propLogic75 _ _ _ fact110 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact112 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact72 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact113 : ZeroDimensionalSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact8 Shared02.fact81 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact114 : ZeroDimensionalSpace (sp3) :=
  propLogic76 _ _ _ fact112 fact113 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact115 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic30 _ _ _ fact93 fact96 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact116 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic17 _ _ _ fact84 fact115 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact117 : ¬(ExtremallyDisconnected (sp3)) :=
  have h289 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h289
  have _h288 : Nonempty (sp6) := inferInstance
  propLogic68 _ _ fact116 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact118 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared00.fact73 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact119 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic18 _ _ _ _ fact118 fact84 fact97 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact120 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h296 : Nonempty (ℕ → Bool) := inferInstance
  have h298 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h298
  have _h297 : Nonempty (sp6) := inferInstance
  propLogic85 _ _ _ fact119 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact121 : CompactSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact2 Shared02.fact42 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact122 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared01.fact2 Shared02.fact42 Shared01.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact123 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h305 : Nonempty (ℕ → Bool) := inferInstance
  have h307 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h307
  have _h306 : Nonempty (sp6) := inferInstance
  propLogic87 _ _ _ _ _ fact121 fact122 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact124 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact20 («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact125 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h312 : Nonempty (ℕ → Bool) := inferInstance
  have h314 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h314
  have _h313 : Nonempty (sp6) := inferInstance
  propLogic77 _ _ _ fact124 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact126 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic60 _ _ _ Shared02.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact127 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h319 : Nonempty (ℕ → Bool) := inferInstance
  have h321 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h321
  have _h320 : Nonempty (sp6) := inferInstance
  propLogic77 _ _ _ fact126 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact128 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic60 _ _ _ Shared02.fact49 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact129 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h326 : Nonempty (ℕ → Bool) := inferInstance
  have h328 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h328
  have _h327 : Nonempty (sp6) := inferInstance
  propLogic77 _ _ _ fact128 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact130 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic88 _ _ Shared00.fact75 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact131 : ¬(PreconnectedSpace (sp3)) :=
  have _h333 : Nonempty (ℕ → Bool) := inferInstance
  have h335 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h335
  have _h334 : Nonempty (sp6) := inferInstance
  propLogic75 _ _ _ fact130 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact132 : CompactSpace (sp3) :=
  propLogic76 _ _ _ fact83 fact121 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact133 : ¬(Finite (sp5)) :=
  propLogic89 _ _ _ Shared01.fact24 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact134 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact15 («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact135 : ¬(Countable (sp5)) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact136 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
private theorem fact137 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ Shared01.fact5 fact136 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact138 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic91 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact139 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic92 _ _ _ Shared01.fact196 Shared01.fact199 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact140 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic33 _ _ _ _ fact138 fact139 fact136 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3))
private theorem fact141 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic90 _ _ _ Shared01.fact37 fact140 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact142 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact34 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact143 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared01.fact10 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact144 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic93 _ _ _ Shared01.fact197 Shared01.fact192 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact145 : ¬(FirstCountableTopology (sp5)) :=
  propLogic94 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact146 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact147 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact148 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic94 _ _ _ fact147 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact149 : ¬(SequentialSpace (sp5)) :=
  propLogic94 _ _ _ fact146 («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact150 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h371 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h370 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic16 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact150 fact144 h371
  exact h370
private theorem fact152 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic94 _ _ _ fact151 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h375 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h374 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic5 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) fact150 h375
    exact h374
private theorem fact154 : TopologyByExample.RadialSpace (sp5) :=
  propLogic90 _ _ _ Shared01.fact21 fact153 («conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact155 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic95 _ _ Shared01.fact191 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact156 : SeqCompactSpace (sp5) :=
  propLogic90 _ _ _ Shared01.fact22 fact155 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact157 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic96 _ _ _ Shared01.fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact158 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact136 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact159 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic97 _ _ _ Shared01.fact14 fact158 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact160 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact161 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic68 _ _ Shared01.fact193 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)))
private theorem fact162 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic94 _ _ _ fact161 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact163 : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic98 _ _ _ _ Shared01.fact187 Shared01.fact196 Shared01.fact199 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact164 : CompletelyNormalSpace (sp5) :=
  propLogic90 _ _ _ Shared01.fact7 fact163 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact165 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact30 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact166 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact36 («conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact167 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic99 _ _ _ Shared01.fact200 Shared01.fact199 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact168 : ZeroDimensionalSpace (sp5) :=
  propLogic90 _ _ _ Shared01.fact8 fact167 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact169 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic89 _ _ _ Shared01.fact26 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact170 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact28 («conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact171 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ Shared01.fact2 fact138 Shared01.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact172 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact20 («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact173 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact174 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact173 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact175 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic94 _ _ _ fact174 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact176 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic94 _ _ _ fact173 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact177 : ¬(PreconnectedSpace (sp5)) :=
  have _h422 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h423 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact178 : CompactSpace (sp5) :=
  propLogic90 _ _ _ Shared01.fact2 fact138 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact179 : T2Space (sp5) :=
  propLogic90 _ _ _ Shared01.fact3 fact139 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact180 : ¬(Finite (sp6)) :=
  propLogic62 _ _ _ Shared01.fact24 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact181 : ¬(Countable (sp6)) :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact182 : FrechetUrysohnSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact17 Shared02.fact64 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact183 : TopologyByExample.RadialSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact21 Shared02.fact76 («conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact184 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic71 _ _ _ Shared01.fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact185 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic67 _ _ _ Shared01.fact14 Shared02.fact45 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact186 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact6 Shared02.fact70 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact187 : CompletelyNormalSpace (sp6) :=
  propLogic64 _ _ _ Shared01.fact7 Shared02.fact44 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact36 («conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact189 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic62 _ _ _ Shared01.fact26 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact190 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact28 («conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact191 : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ Shared01.fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact192 : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact193 : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic76 _ _ _ Shared01.fact8 fact192 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact194 : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact195 : TotallyDisconnectedSpace (sp6) :=
  propLogic64 _ _ _ fact194 Shared02.fact72 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact196 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic3 _ _ Shared01.fact34 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact197 : ¬(DiscreteTopology (sp6)) :=
  propLogic62 _ _ _ fact196 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact198 : ¬(PreconnectedSpace (sp6)) :=
  propLogic17 _ _ _ fact195 fact197 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
private theorem fact199 : ¬(SecondCountableTopology (sp8)) :=
  have _h469 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared03.fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact200 : ¬(Finite (sp8)) :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp8)))
private theorem fact201 : ¬(Countable TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ Shared03.fact25 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact202 : ¬(Countable (sp8)) :=
  have _h475 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h476 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ fact201 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact203 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic40 _ _ _ Shared03.fact2 fact67 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)) (h1 := h1) (h2 := h2))
private theorem fact204 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic40 _ _ _ Shared03.fact34 fact70 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact205 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h483 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h484 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ Shared03.fact30 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact206 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h487 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared03.fact25 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact207 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h490 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared03.fact12 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact208 : ¬(FirstCountableTopology (sp8)) :=
  have _h493 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared03.fact18 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact209 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic5 _ _ Shared00.fact78 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact210 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic40 _ _ _ Shared03.fact11 fact209 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact211 : FrechetUrysohnSpace (sp8) :=
  propLogic5 _ _ fact210 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp8)))
private theorem fact212 : SequentialSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ Shared03.fact22 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact213 : SequentialSpace (sp8) :=
  propLogic101 _ _ _ _ _ _ _ _ _ fact212 fact83 fact84 fact79 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact214 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact215 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic65 _ _ _ _ _ _ _ Shared03.fact3 Shared03.fact7 fact214 fact89 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact216 : TopologyByExample.RadialSpace (sp8) :=
  propLogic5 _ _ fact211 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact217 : SeqCompactSpace (sp8) :=
  propLogic40 _ _ _ Shared03.fact8 fact93 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact218 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h514 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h515 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ _ Shared03.fact23 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact219 : T2Space (sp8) :=
  propLogic40 _ _ _ Shared03.fact7 fact84 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact220 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic28 _ _ _ fact219 fact217 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp8)))
private theorem fact221 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h522 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared03.fact27 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact222 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  have _h525 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h526 : Nonempty (ℕ → Bool) := inferInstance
  propLogic72 _ _ _ Shared03.fact24 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact223 : ¬(CompletelyNormalSpace (sp8)) :=
  have _h529 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared03.fact4 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact224 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h532 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h533 : Nonempty (ℕ → Bool) := inferInstance
  propLogic72 _ _ _ Shared03.fact26 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact225 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h536 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h537 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ Shared03.fact33 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h540 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h541 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ Shared03.fact35 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact227 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h544 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared03.fact17 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact228 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h547 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h548 : Nonempty (ℕ → Bool) := inferInstance
  propLogic72 _ _ _ Shared03.fact21 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact229 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h551 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h552 : Nonempty (ℕ → Bool) := inferInstance
  propLogic73 _ _ _ _ _ Shared03.fact3 Shared03.fact29 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact230 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h555 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h556 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ Shared03.fact15 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact231 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic5 _ _ Shared00.fact77 (fun _ ↦ «conditional_rule.countable-power-eberlein-compact» (X := (Bool)))
private theorem fact232 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic40 _ _ _ Shared03.fact10 fact231 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact233 : ¬(PreconnectedSpace (sp8)) :=
  have _h563 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h564 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ _ fact130 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact234 : CompactSpace (sp8) :=
  propLogic40 _ _ _ Shared03.fact3 fact83 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact235 : ¬(SecondCountableTopology (sp7)) :=
  have _h570 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact23 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact236 : ¬(Finite (sp7)) :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact237 : ¬(Countable (sp7)) :=
  have _h574 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h575 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ Shared01.fact16 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact238 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic40 _ _ _ Shared01.fact5 fact67 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)) (h1 := h1) (h2 := h2))
private theorem fact239 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic40 _ _ _ Shared01.fact37 fact70 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact240 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h582 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h583 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ Shared01.fact34 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact241 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  have _h586 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact15 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact242 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h589 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact10 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact243 : FirstCountableTopology (sp7) :=
  propLogic40 _ _ _ Shared01.fact4 fact79 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact244 : FrechetUrysohnSpace (sp7) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact245 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic5 _ _ fact79 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
private theorem fact246 : SequentialSpace (ℕ → Bool) :=
  propLogic5 _ _ fact245 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
private theorem fact247 : SequentialSpace (sp7) :=
  propLogic63 _ _ _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact4 fact246 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact248 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic65 _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact19 fact89 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact249 : TopologyByExample.RadialSpace (sp7) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact250 : SeqCompactSpace (sp7) :=
  propLogic40 _ _ _ Shared01.fact22 fact93 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact251 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h608 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h609 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ _ Shared01.fact27 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact252 : T2Space (sp7) :=
  propLogic40 _ _ _ Shared01.fact3 fact84 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact253 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic28 _ _ _ fact252 fact250 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7)))
private theorem fact254 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h616 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact35 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact255 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic102 _ _ _ _ _ _ _ _ _ Shared01.fact35 fact104 fact79 fact105 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact256 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic6 _ _ _ fact252 fact255 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact257 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h623 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h624 : Nonempty (ℕ → Bool) := inferInstance
  propLogic72 _ _ _ Shared01.fact30 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact258 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h627 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h628 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ Shared01.fact36 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact259 : ZeroDimensionalSpace (sp7) :=
  propLogic40 _ _ _ Shared01.fact8 fact112 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact260 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h633 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ Shared01.fact26 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact261 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h636 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h637 : Nonempty (ℕ → Bool) := inferInstance
  propLogic72 _ _ _ Shared01.fact28 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact262 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h640 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h641 : Nonempty (ℕ → Bool) := inferInstance
  propLogic73 _ _ _ _ _ Shared01.fact2 Shared01.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact263 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h644 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h645 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ Shared01.fact20 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact264 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic40 _ _ _ Shared01.fact0 fact231 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact265 : TopologyByExample.CorsonCompactSpace (sp7) :=
  propLogic40 _ _ _ Shared01.fact1 fact209 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact266 : ¬(PreconnectedSpace (sp7)) :=
  have _h652 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h653 : Nonempty (ℕ → Bool) := inferInstance
  propLogic62 _ _ _ Shared01.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact267 : CompactSpace (sp7) :=
  propLogic40 _ _ _ Shared01.fact2 fact83 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact268 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ Shared03.fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact269 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h662 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact270 : ¬(SecondCountableTopology (sp1)) :=
  propLogic103 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact19 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact271 : ¬(Finite (sp1)) :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact272 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic103 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact25 («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact273 : ¬(Countable (sp1)) :=
  propLogic3 _ _ fact272 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact274 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic104 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact29 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact275 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic105 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact39 Shared03.fact34 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact276 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic103 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact30 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact277 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic106 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact12 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact278 : ¬(FirstCountableTopology (sp1)) :=
  propLogic106 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact18 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact279 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact54 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact280 : ¬(SequentialSpace (sp1)) :=
  propLogic107 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact53 («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact281 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact44 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact282 : TopologyByExample.RadialSpace (sp1) :=
  propLogic105 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact58 Shared03.fact31 («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact283 : SeqCompactSpace (sp1) :=
  propLogic105 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact65 Shared03.fact8 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact284 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic108 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact23 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact285 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic109 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact38 Shared03.fact9 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact286 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic103 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact27 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact287 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic103 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact24 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact288 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic106 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact4 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact289 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic103 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact26 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact290 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic103 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact33 («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic103 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact35 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact292 : T2Space (sp1) :=
  propLogic105 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact34 Shared03.fact7 («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact293 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic24 _ _ _ Shared03.fact6 Shared03.fact14 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact294 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ fact293 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact295 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic103 _ _ _ _ _ Shared00.fact56 fact269 fact294 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact296 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic39 _ _ _ fact292 fact295 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact297 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic110 _ _ _ _ _ Shared00.fact56 fact269 Shared03.fact21 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h719 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h718 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact288 h719
  exact h718
private theorem fact299 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic8 _ _ fact277 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact300 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact47 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact301 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact40 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact302 : PreconnectedSpace (sp1) :=
  propLogic111 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact37 Shared03.fact6 («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact303 : CompactSpace (sp1) :=
  propLogic111 _ _ _ _ _ Shared00.fact56 fact269 Shared00.fact31 Shared03.fact3 («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact304 : ¬(SecondCountableTopology (sp2)) :=
  propLogic112 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact19 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact305 : ¬(Finite (sp2)) :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact306 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic112 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact25 («conditional_rule.wedge-separable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact307 : ¬(Countable (sp2)) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact308 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic113 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact2 Shared00.fact166 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact309 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic114 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact34 Shared00.fact208 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact310 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic112 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact30 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact311 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic115 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact12 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact312 : ¬(FirstCountableTopology (sp2)) :=
  propLogic115 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact18 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact313 : FrechetUrysohnSpace (sp2) :=
  propLogic113 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact22 Shared00.fact180 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact314 : SequentialSpace (sp2) :=
  propLogic114 _ _ _ _ _ fact269 Shared00.fact197 fact212 Shared00.fact181 («conditional_rule.wedge-sequential» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact315 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic113 _ _ _ _ _ fact269 Shared00.fact197 fact214 Shared00.fact182 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact316 : TopologyByExample.RadialSpace (sp2) :=
  propLogic114 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact31 Shared00.fact205 («conditional_rule.wedge-radial» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact317 : SeqCompactSpace (sp2) :=
  propLogic114 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact8 Shared00.fact207 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact318 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic116 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact23 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact319 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic117 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact9 Shared00.fact171 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact320 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic112 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact27 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact321 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic112 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact24 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact322 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic115 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact4 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact323 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic112 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact26 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact324 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic112 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact33 («conditional_rule.wedge-scattered» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact325 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic112 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact35 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact326 : T2Space (sp2) :=
  propLogic114 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact7 Shared00.fact187 («conditional_rule.wedge-t2» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact327 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic112 _ _ _ _ _ fact269 Shared00.fact197 fact294 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact328 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic39 _ _ _ fact326 fact327 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact329 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic118 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact21 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h783 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (CompletelyNormalSpace (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp2))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp2))
  have h782 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact322 h783
  exact h782
private theorem fact331 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic8 _ _ fact311 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact332 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic119 _ _ _ _ _ fact269 Shared00.fact197 Shared00.fact186 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact333 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic119 _ _ _ _ _ fact269 Shared00.fact197 Shared00.fact175 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact334 : PreconnectedSpace (sp2) :=
  propLogic113 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact6 Shared00.fact170 («conditional_rule.wedge-connected» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact335 : CompactSpace (sp2) :=
  propLogic113 _ _ _ _ _ fact269 Shared00.fact197 Shared03.fact3 Shared00.fact167 («conditional_rule.wedge-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
-- 0000000001101100000010000000: sum(product(alexandroff-duplicate-cantor, franklin-compact), fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(Finite (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact0, fact2, fact3, fact4, fact5, fact1, fact6, fact7, fact10, fact12, fact14, fact15, fact17, fact18, fact21, fact22, fact24, fact26, fact27, fact29, fact31, fact32, fact33, fact35, fact36, fact38, fact40, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1062400 : Nat).testBit i.val) :=
  Core.mk_realises 1062400 (dec_false fact0) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact1) (dec_false fact6) (dec_false fact7) (dec_false fact10) (dec_true fact12) (dec_true fact14) (dec_false fact15) (dec_true fact17) (dec_true fact18) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact27) (dec_false fact29) (dec_true fact31) (dec_false fact32) (dec_false fact33) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact42, fact43⟩, realises33⟩
-- 0011000001101100000010000000: product(alexandroff-duplicate-cantor, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact9, fact11, fact13, fact8, fact16, fact53, fact20, fact54, fact23, fact25, fact55, fact28, fact30, fact56, fact57, fact58, fact59, fact37, fact39, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  Core.mk_realises 1062412 (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact9) (dec_true fact11) (dec_true fact13) (dec_false fact8) (dec_true fact16) (dec_true fact53) (dec_false fact20) (dec_false fact54) (dec_false fact23) (dec_false fact25) (dec_false fact55) (dec_false fact28) (dec_true fact30) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact37) (dec_false fact39) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact34, fact19⟩, realises34⟩
-- 0011000111111100000010000000: product(cantor-set, sum(alexandroff-duplicate-cantor, double-arrow))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(Finite ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(Countable ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (Cardinal.mk ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (SequentialSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (SeqCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), @OrderTopology ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) := ⟨fact63, fact65, fact69, fact72, fact74, fact76, fact78, fact81, fact82, fact86, fact91, fact92, fact95, fact98, fact101, fact103, fact107, fact106, fact109, fact111, fact114, fact117, fact120, fact123, fact125, fact127, fact129, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) = (fun i ↦ (1064844 : Nat).testBit i.val) :=
  Core.mk_realises 1064844 (dec_false fact63) (dec_false fact65) (dec_true fact69) (dec_true fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_true fact81) (dec_true fact82) (dec_true fact86) (dec_true fact91) (dec_true fact92) (dec_true fact95) (dec_true fact98) (dec_false fact101) (dec_false fact103) (dec_false fact107) (dec_false fact106) (dec_false fact109) (dec_false fact111) (dec_true fact114) (dec_false fact117) (dec_false fact120) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064844 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), inferInstance, ⟨fact132, fact100⟩, realises42⟩
-- 0011000000011100010010000000: sum(alexandroff-duplicate-cantor, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact133, fact135, fact137, fact141, fact142, fact134, fact143, fact145, fact148, fact149, fact152, fact154, fact156, fact157, fact159, fact160, fact162, fact164, fact165, fact166, fact168, fact169, fact170, fact171, fact172, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  Core.mk_realises 1193996 (dec_false fact133) (dec_false fact135) (dec_true fact137) (dec_true fact141) (dec_false fact142) (dec_false fact134) (dec_false fact143) (dec_false fact145) (dec_false fact148) (dec_false fact149) (dec_false fact152) (dec_true fact154) (dec_true fact156) (dec_true fact157) (dec_false fact159) (dec_false fact160) (dec_false fact162) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact175) (dec_false fact176) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact178, fact179⟩, realises55⟩
-- 0011000111111100110010000000: sum(alexandroff-duplicate-cantor, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact180, fact181, fact68, fact71, fact73, fact75, fact77, fact80, fact182, fact85, fact90, fact183, fact94, fact184, fact185, fact102, fact186, fact187, fact108, fact188, fact113, fact189, fact190, fact122, fact124, fact126, fact128, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  Core.mk_realises 1261452 (dec_false fact180) (dec_false fact181) (dec_true fact68) (dec_true fact71) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_true fact80) (dec_true fact182) (dec_true fact85) (dec_true fact90) (dec_true fact183) (dec_true fact94) (dec_true fact184) (dec_false fact185) (dec_false fact102) (dec_true fact186) (dec_true fact187) (dec_false fact108) (dec_false fact188) (dec_true fact113) (dec_false fact189) (dec_false fact190) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact121, fact99⟩, realises58⟩
-- 0011000011111100000000000110: product(alexandroff-square, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(Finite ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) := ⟨fact200, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact211, fact213, fact215, fact216, fact217, fact218, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact232, fact210, fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) = (fun i ↦ (100679436 : Nat).testBit i.val) :=
  Core.mk_realises 100679436 (dec_false fact200) (dec_false fact202) (dec_true fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact211) (dec_true fact213) (dec_true fact215) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact232) (dec_true fact210) (dec_false fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679436 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)), inferInstance, ⟨fact234, fact219⟩, realises109⟩
-- 0011000111111100000010000110: product(alexandroff-duplicate-cantor, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) := ⟨fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact247, fact248, fact249, fact250, fact251, fact253, fact254, fact256, fact255, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) = (fun i ↦ (101728140 : Nat).testBit i.val) :=
  Core.mk_realises 101728140 (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_true fact244) (dec_true fact247) (dec_true fact248) (dec_true fact249) (dec_true fact250) (dec_true fact251) (dec_false fact253) (dec_false fact254) (dec_false fact256) (dec_false fact255) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728140 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)), inferInstance, ⟨fact267, fact252⟩, realises116⟩
-- 0011000111111100110010000110: alexandroff-duplicate-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) := ⟨Shared01.fact24, Shared01.fact16, Shared01.fact5, Shared01.fact37, Shared01.fact34, Shared01.fact15, Shared01.fact10, Shared01.fact4, Shared01.fact17, Shared01.fact18, Shared01.fact19, Shared01.fact21, Shared01.fact22, Shared01.fact27, Shared01.fact14, Shared01.fact35, Shared01.fact6, Shared01.fact7, Shared01.fact30, Shared01.fact36, Shared01.fact8, Shared01.fact26, Shared01.fact28, Shared01.fact33, Shared01.fact20, Shared01.fact0, Shared01.fact1, Shared01.fact13⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow (TopologyByExample.AlexandroffDuplicateCantor.Space) = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  Core.mk_realises 101924748 (dec_false Shared01.fact24) (dec_false Shared01.fact16) (dec_true Shared01.fact5) (dec_true Shared01.fact37) (dec_false Shared01.fact34) (dec_false Shared01.fact15) (dec_false Shared01.fact10) (dec_true Shared01.fact4) (dec_true Shared01.fact17) (dec_true Shared01.fact18) (dec_true Shared01.fact19) (dec_true Shared01.fact21) (dec_true Shared01.fact22) (dec_true Shared01.fact27) (dec_false Shared01.fact14) (dec_false Shared01.fact35) (dec_true Shared01.fact6) (dec_true Shared01.fact7) (dec_false Shared01.fact30) (dec_false Shared01.fact36) (dec_true Shared01.fact8) (dec_false Shared01.fact26) (dec_false Shared01.fact28) (dec_false Shared01.fact33) (dec_false Shared01.fact20) (dec_true Shared01.fact0) (dec_true Shared01.fact1) (dec_false Shared01.fact13)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicateCantor.Space), inferInstance, ⟨Shared01.fact2, Shared01.fact3⟩, realises119⟩
-- 0001000000011100000000000001: wedge(connected-lexicographic-cube-kappa, alexandroff-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) := ⟨fact271, fact273, fact274, fact275, fact276, fact272, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact296, fact297, fact298, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  Core.mk_realises 134232072 (dec_false fact271) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_false fact272) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), inferInstance, ⟨fact303, fact292⟩, realises137⟩
-- 0011000011111100000000000001: wedge(alexandroff-square, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) := ⟨fact305, fact307, fact308, fact309, fact310, fact306, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact328, fact329, fact330, fact331, fact332, fact333, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233868 : Nat).testBit i.val) :=
  Core.mk_realises 134233868 (dec_false fact305) (dec_false fact307) (dec_true fact308) (dec_true fact309) (dec_false fact310) (dec_false fact306) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233868 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)), inferInstance, ⟨fact335, fact326⟩, realises140⟩
-- 0011000011111100000000000111: alexandroff-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(Finite TopologyByExample.AlexandroffSquare)) ∧ (¬(Countable TopologyByExample.AlexandroffSquare)) ∧ (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.AlexandroffSquare)) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) ∧ (SequentialSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) ∧ (SeqCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) ∧ (PreconnectedSpace TopologyByExample.AlexandroffSquare) := ⟨Shared03.fact20, fact201, Shared03.fact2, Shared03.fact34, Shared03.fact30, Shared03.fact25, Shared03.fact12, Shared03.fact18, Shared03.fact22, fact212, fact214, Shared03.fact31, Shared03.fact8, Shared03.fact23, Shared03.fact9, Shared03.fact27, Shared03.fact24, Shared03.fact4, Shared03.fact26, Shared03.fact33, Shared03.fact35, Shared03.fact17, Shared03.fact21, Shared03.fact29, Shared03.fact15, Shared03.fact10, Shared03.fact11, Shared03.fact6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.AlexandroffSquare) = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  Core.mk_realises 234897164 (dec_false Shared03.fact20) (dec_false fact201) (dec_true Shared03.fact2) (dec_true Shared03.fact34) (dec_false Shared03.fact30) (dec_false Shared03.fact25) (dec_false Shared03.fact12) (dec_false Shared03.fact18) (dec_true Shared03.fact22) (dec_true fact212) (dec_true fact214) (dec_true Shared03.fact31) (dec_true Shared03.fact8) (dec_true Shared03.fact23) (dec_false Shared03.fact9) (dec_false Shared03.fact27) (dec_false Shared03.fact24) (dec_false Shared03.fact4) (dec_false Shared03.fact26) (dec_false Shared03.fact33) (dec_false Shared03.fact35) (dec_false Shared03.fact17) (dec_false Shared03.fact21) (dec_false Shared03.fact29) (dec_false Shared03.fact15) (dec_true Shared03.fact10) (dec_true Shared03.fact11) (dec_true Shared03.fact6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffSquare), inferInstance, ⟨Shared03.fact3, Shared03.fact7⟩, realises168⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
