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
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
  propLogic94 _ _ _ Shared00.fact83 («conditional_rule.sum-finite» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact286 («conditional_rule.sum-separable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact3 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic94 _ _ _ Shared03.fact263 («conditional_rule.sum-cardinality-at-most-c» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic94 _ _ _ Shared03.fact262 («conditional_rule.sum-weight-at-most-c» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact91 («conditional_rule.sum-metrizable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ Shared03.fact276 («conditional_rule.sum-countable-chain-condition» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp0)) :=
  propLogic94 _ _ _ Shared03.fact267 («conditional_rule.sum-first-countable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact8 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  have _h20 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h21 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic95 _ _ _ Shared03.fact171 («conditional_rule.product-radial-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact9 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact10 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic96 _ _ _ fact9 («conditional_rule.sum-frechet-urysohn» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact11 : SequentialSpace (sp4) :=
  propLogic97 _ _ _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact4 Shared03.fact157 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact12 : SequentialSpace (sp0) :=
  propLogic98 _ _ _ fact11 Shared03.fact279 («conditional_rule.sum-sequential» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic99 _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact19 Shared03.fact158 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic98 _ _ _ fact13 Shared03.fact280 («conditional_rule.sum-countable-tightness» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic96 _ _ _ fact8 («conditional_rule.sum-radial» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : SeqCompactSpace (sp4) :=
  propLogic18 _ _ _ Shared01.fact22 Shared03.fact164 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact17 : SeqCompactSpace (sp0) :=
  propLogic98 _ _ _ fact16 Shared03.fact272 («conditional_rule.sum-sequentially-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic100 _ _ _ Shared00.fact86 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact19 : T2Space (sp4) :=
  propLogic18 _ _ _ Shared01.fact3 Shared03.fact145 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact20 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic28 _ _ _ fact19 fact16 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact21 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic101 _ _ _ fact20 Shared03.fact349 («conditional_rule.sum-contains-beta-nat» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact268 («conditional_rule.sum-perfectly-normal» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h51 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h52 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic95 _ _ _ Shared03.fact166 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact24 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic96 _ _ _ fact23 («conditional_rule.sum-hereditarily-paracompact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact25 : ¬(CompletelyNormalSpace (sp4)) :=
  have _h57 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  propLogic70 _ _ Shared03.fact143 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact26 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic96 _ _ _ fact25 («conditional_rule.sum-completely-normal» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact287 («conditional_rule.sum-hereditarily-separable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h64 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h65 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact36 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic96 _ _ _ fact28 («conditional_rule.sum-scattered» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact30 : ZeroDimensionalSpace (sp4) :=
  propLogic18 _ _ _ Shared01.fact8 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact31 : ZeroDimensionalSpace (sp0) :=
  propLogic98 _ _ _ fact30 Shared03.fact299 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact32 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic94 _ _ _ Shared00.fact85 («conditional_rule.sum-extremally-disconnected» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact33 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact87 («conditional_rule.sum-f-space» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : CompactSpace (sp4) :=
  propLogic18 _ _ _ Shared01.fact2 Shared03.fact142 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact35 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic102 _ _ _ _ _ fact34 Shared03.fact260 Shared03.fact289 («conditional_rule.sum-linearly-orderable-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact82 («conditional_rule.sum-dyadic» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h84 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h85 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic94 _ _ _ Shared03.fact159 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact38 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic96 _ _ _ fact37 («conditional_rule.sum-eberlein-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact39 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h90 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h91 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic94 _ _ _ Shared03.fact154 («conditional_rule.product-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact40 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic96 _ _ _ fact39 («conditional_rule.sum-corson-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(PreconnectedSpace (sp0)) :=
  have h96 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h96
  have h97 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  let : Nonempty TopologyByExample.FranklinCompact.Space := h97
  have _h95 : Nonempty (sp4) := inferInstance
  have _h98 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact42 : CompactSpace (sp0) :=
  propLogic98 _ _ _ fact34 Shared03.fact260 («conditional_rule.sum-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact43 : T2Space (sp0) :=
  propLogic98 _ _ _ fact19 Shared03.fact261 («conditional_rule.sum-t2» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact44 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ Shared02.fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact45 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h109 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact46 : ¬(SecondCountableTopology (sp1)) :=
  propLogic104 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact19 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact47 : ¬(Finite (sp1)) :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact48 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact25 («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact49 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact50 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic105 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact134 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact51 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic106 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact144 Shared02.fact34 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact52 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact30 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact53 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic107 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact12 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact54 : ¬(FirstCountableTopology (sp1)) :=
  propLogic107 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact18 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact55 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic105 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact159 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact56 : ¬(SequentialSpace (sp1)) :=
  propLogic108 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact158 («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact57 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic105 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact149 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact58 : TopologyByExample.RadialSpace (sp1) :=
  propLogic106 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact163 Shared02.fact31 («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact59 : SeqCompactSpace (sp1) :=
  propLogic106 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact170 Shared02.fact8 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact60 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic109 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact23 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact61 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic110 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact143 Shared02.fact9 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact62 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact27 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact63 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact24 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact64 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic107 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact4 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact65 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact26 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact66 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact33 («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact67 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact35 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact68 : T2Space (sp1) :=
  propLogic106 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact139 Shared02.fact7 («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact69 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic10 _ _ _ Shared02.fact6 Shared02.fact14 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact70 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact71 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic104 _ _ _ _ _ Shared02.fact161 fact45 fact70 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact72 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic33 _ _ _ fact68 fact71 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact73 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic111 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact21 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h166 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h165 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic4 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact64 h166
  exact h165
private theorem fact75 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact76 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic105 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact152 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact77 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic105 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact145 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact78 : PreconnectedSpace (sp1) :=
  propLogic112 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact142 Shared02.fact6 («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact79 : CompactSpace (sp1) :=
  propLogic112 _ _ _ _ _ Shared02.fact161 fact45 Shared02.fact136 Shared02.fact3 («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact80 : ¬(Finite (sp5)) :=
  propLogic92 _ _ _ Shared01.fact24 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact81 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact15 («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact82 : ¬(Countable (sp5)) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact83 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic113 _ _ _ Shared01.fact5 Shared03.fact204 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact84 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic113 _ _ _ Shared01.fact37 Shared03.fact254 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact85 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact34 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact86 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ Shared01.fact10 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact87 : ¬(FirstCountableTopology (sp5)) :=
  propLogic87 _ _ _ Shared03.fact224 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact88 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic87 _ _ _ Shared03.fact214 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact89 : ¬(SequentialSpace (sp5)) :=
  propLogic87 _ _ _ Shared03.fact213 («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact90 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic87 _ _ _ Shared03.fact225 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact91 : TopologyByExample.RadialSpace (sp5) :=
  propLogic113 _ _ _ Shared01.fact21 Shared03.fact248 («conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact92 : SeqCompactSpace (sp5) :=
  propLogic113 _ _ _ Shared01.fact22 Shared03.fact253 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact93 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic114 _ _ _ Shared01.fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact94 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic115 _ _ _ Shared01.fact14 Shared03.fact212 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact95 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact96 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic87 _ _ _ Shared03.fact242 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact97 : CompletelyNormalSpace (sp5) :=
  propLogic113 _ _ _ Shared01.fact7 Shared03.fact210 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact98 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact30 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact99 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact36 («conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact100 : ZeroDimensionalSpace (sp5) :=
  propLogic113 _ _ _ Shared01.fact8 Shared03.fact257 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact101 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic92 _ _ _ Shared01.fact26 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact102 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact28 («conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact103 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared01.fact2 Shared03.fact205 Shared01.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact104 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact20 («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact105 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic87 _ _ _ Shared03.fact227 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact106 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic87 _ _ _ Shared03.fact215 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact107 : ¬(PreconnectedSpace (sp5)) :=
  have _h232 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h233 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact108 : CompactSpace (sp5) :=
  propLogic113 _ _ _ Shared01.fact2 Shared03.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact109 : T2Space (sp5) :=
  propLogic113 _ _ _ Shared01.fact3 Shared03.fact233 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact110 : ¬(SecondCountableTopology (sp4)) :=
  have _h241 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic70 _ _ Shared01.fact23 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact111 : ¬(Finite (sp4)) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact112 : ¬(Countable (sp4)) :=
  have _h245 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h246 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact16 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact113 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic18 _ _ _ Shared01.fact5 Shared03.fact141 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact114 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic18 _ _ _ Shared01.fact37 Shared03.fact173 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact115 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h253 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h254 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact34 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact116 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h257 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic70 _ _ Shared01.fact15 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact117 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h260 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic70 _ _ Shared01.fact10 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact118 : ¬(FirstCountableTopology (sp4)) :=
  have _h263 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  propLogic70 _ _ Shared03.fact163 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact119 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h266 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h267 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic117 _ _ _ Shared01.fact27 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact120 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h270 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic70 _ _ Shared01.fact35 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact121 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h273 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h274 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic118 _ _ _ Shared01.fact30 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact122 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h277 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic70 _ _ Shared01.fact26 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact123 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h280 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h281 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic118 _ _ _ Shared01.fact28 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact124 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h284 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h285 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic119 _ _ _ _ _ Shared01.fact2 Shared01.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact125 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h288 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h289 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact20 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact126 : ¬(PreconnectedSpace (sp4)) :=
  have _h292 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h293 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact127 : ¬(SecondCountableTopology (sp2)) :=
  propLogic120 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact19 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact128 : ¬(Finite (sp2)) :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact129 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic120 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact25 («conditional_rule.wedge-separable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact130 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact131 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic121 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact2 Shared00.fact133 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact132 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic122 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact34 Shared00.fact175 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact133 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic120 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact30 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact134 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic123 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact12 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact135 : ¬(FirstCountableTopology (sp2)) :=
  propLogic123 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact18 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact136 : FrechetUrysohnSpace (sp2) :=
  propLogic121 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact22 Shared00.fact147 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact137 : SequentialSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ Shared02.fact22 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact138 : SequentialSpace (sp2) :=
  propLogic122 _ _ _ _ _ fact45 Shared00.fact164 fact137 Shared00.fact148 («conditional_rule.wedge-sequential» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact139 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact140 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic121 _ _ _ _ _ fact45 Shared00.fact164 fact139 Shared00.fact149 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact141 : TopologyByExample.RadialSpace (sp2) :=
  propLogic122 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact31 Shared00.fact172 («conditional_rule.wedge-radial» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact142 : SeqCompactSpace (sp2) :=
  propLogic122 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact8 Shared00.fact174 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact143 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic124 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact23 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact144 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic125 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact9 Shared00.fact138 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact145 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic120 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact27 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact146 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic120 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact24 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact147 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic123 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact4 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact148 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic120 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact26 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact149 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic120 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact33 («conditional_rule.wedge-scattered» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact150 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic120 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact35 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact151 : T2Space (sp2) :=
  propLogic122 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact7 Shared00.fact154 («conditional_rule.wedge-t2» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact152 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic120 _ _ _ _ _ fact45 Shared00.fact164 fact70 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact153 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic33 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact154 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic126 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact21 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h352 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (CompletelyNormalSpace (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp2))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp2))
  have h351 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic4 (CompletelyNormalSpace (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact147 h352
  exact h351
private theorem fact156 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact157 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic127 _ _ _ _ _ fact45 Shared00.fact164 Shared00.fact153 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact158 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic127 _ _ _ _ _ fact45 Shared00.fact164 Shared00.fact142 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact159 : PreconnectedSpace (sp2) :=
  propLogic121 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact6 Shared00.fact137 («conditional_rule.wedge-connected» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact160 : CompactSpace (sp2) :=
  propLogic121 _ _ _ _ _ fact45 Shared00.fact164 Shared02.fact3 Shared00.fact134 («conditional_rule.wedge-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact161 : ¬(SecondCountableTopology (sp8)) :=
  have _h365 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact162 : ¬(Finite (sp8)) :=
  propLogic5 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp8)))
private theorem fact163 : ¬(Countable TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ Shared02.fact25 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact164 : ¬(Countable (sp8)) :=
  have _h371 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h372 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ fact163 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact165 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic18 _ _ _ Shared02.fact2 Shared03.fact42 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)) (h1 := h1) (h2 := h2))
private theorem fact166 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic18 _ _ _ Shared02.fact34 Shared03.fact97 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact167 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h379 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h380 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ Shared02.fact30 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact168 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h383 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact25 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact169 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h386 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact12 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact170 : ¬(FirstCountableTopology (sp8)) :=
  have _h389 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact18 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact171 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic18 _ _ _ Shared02.fact11 Shared03.fact59 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact172 : FrechetUrysohnSpace (sp8) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp8)))
private theorem fact173 : SequentialSpace (sp8) :=
  propLogic128 _ _ _ _ _ _ _ _ _ fact137 Shared03.fact45 Shared03.fact73 Shared03.fact83 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact174 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic99 _ _ _ _ _ _ _ Shared02.fact3 Shared02.fact7 fact139 Shared03.fact67 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact175 : TopologyByExample.RadialSpace (sp8) :=
  propLogic3 _ _ fact172 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact176 : SeqCompactSpace (sp8) :=
  propLogic18 _ _ _ Shared02.fact8 Shared03.fact76 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact177 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h404 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h405 : Nonempty (ℕ → Bool) := inferInstance
  propLogic117 _ _ _ Shared02.fact23 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact178 : T2Space (sp8) :=
  propLogic18 _ _ _ Shared02.fact7 Shared03.fact73 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact179 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic28 _ _ _ fact178 fact176 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp8)))
private theorem fact180 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h412 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact27 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact181 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  have _h415 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h416 : Nonempty (ℕ → Bool) := inferInstance
  propLogic118 _ _ _ Shared02.fact24 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact182 : ¬(CompletelyNormalSpace (sp8)) :=
  have _h419 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact4 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact183 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h422 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h423 : Nonempty (ℕ → Bool) := inferInstance
  propLogic118 _ _ _ Shared02.fact26 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact184 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h426 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h427 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ Shared02.fact33 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h430 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h431 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ Shared02.fact35 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact186 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h434 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared02.fact17 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact187 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h437 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h438 : Nonempty (ℕ → Bool) := inferInstance
  propLogic118 _ _ _ Shared02.fact21 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact188 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h441 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h442 : Nonempty (ℕ → Bool) := inferInstance
  propLogic119 _ _ _ _ _ Shared02.fact3 Shared02.fact29 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact189 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h445 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h446 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ Shared02.fact15 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact190 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic18 _ _ _ Shared02.fact10 Shared03.fact71 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact191 : ¬(PreconnectedSpace (sp8)) :=
  have _h451 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  have _h452 : Nonempty (ℕ → Bool) := inferInstance
  propLogic94 _ _ _ Shared03.fact54 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact192 : CompactSpace (sp8) :=
  propLogic18 _ _ _ Shared02.fact3 Shared03.fact45 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact193 : ¬(SecondCountableTopology (sp6)) :=
  propLogic96 _ _ _ Shared01.fact23 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact194 : ¬(SecondCountableTopology (sp3)) :=
  have _h460 : Nonempty (ℕ → Bool) := inferInstance
  propLogic47 _ _ fact193 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact195 : ¬(Finite (sp3)) :=
  propLogic5 _ _ fact194 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact196 : ¬(Countable (sp3)) :=
  have _h464 : Nonempty (ℕ → Bool) := inferInstance
  have h466 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h466
  have _h465 : Nonempty (sp6) := inferInstance
  propLogic129 _ _ _ Shared03.fact60 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact197 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic98 _ _ _ Shared01.fact5 Shared02.fact173 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact198 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic130 _ _ _ Shared03.fact42 fact197 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp6)) (h1 := h1) (h2 := h2))
private theorem fact199 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic98 _ _ _ Shared01.fact37 Shared02.fact214 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact200 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic130 _ _ _ Shared03.fact97 fact199 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact201 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact34 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact202 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h479 : Nonempty (ℕ → Bool) := inferInstance
  have h481 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h481
  have _h480 : Nonempty (sp6) := inferInstance
  propLogic131 _ _ _ fact201 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact203 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact15 («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact204 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h486 : Nonempty (ℕ → Bool) := inferInstance
  propLogic47 _ _ fact203 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact205 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared01.fact10 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact206 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h491 : Nonempty (ℕ → Bool) := inferInstance
  propLogic47 _ _ fact205 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact207 : FirstCountableTopology (sp6) :=
  propLogic98 _ _ _ Shared01.fact4 Shared02.fact189 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact208 : FirstCountableTopology (sp3) :=
  propLogic130 _ _ _ Shared03.fact83 fact207 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact209 : FrechetUrysohnSpace (sp3) :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)))
private theorem fact210 : SequentialSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact18 Shared02.fact199 («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact211 : SequentialSpace (sp3) :=
  propLogic132 _ _ _ _ _ _ _ _ _ Shared03.fact45 Shared03.fact73 Shared03.fact83 fact210 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact212 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact19 Shared02.fact186 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact213 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic133 _ _ _ _ _ _ _ Shared03.fact45 Shared03.fact73 Shared03.fact67 fact212 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact214 : TopologyByExample.RadialSpace (sp3) :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact215 : SeqCompactSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact22 Shared02.fact213 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact216 : SeqCompactSpace (sp3) :=
  propLogic130 _ _ _ Shared03.fact76 fact215 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact217 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h514 : Nonempty (ℕ → Bool) := inferInstance
  have h516 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h516
  have _h515 : Nonempty (sp6) := inferInstance
  propLogic134 _ _ _ Shared03.fact80 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact218 : T2Space (sp6) :=
  propLogic98 _ _ _ Shared01.fact3 Shared02.fact193 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact219 : T2Space (sp3) :=
  propLogic130 _ _ _ Shared03.fact73 fact218 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact220 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic28 _ _ _ fact219 fact216 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact221 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact222 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h527 : Nonempty (ℕ → Bool) := inferInstance
  propLogic47 _ _ fact221 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact223 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic88 _ _ _ _ _ _ _ _ _ fact221 Shared03.fact91 Shared03.fact83 Shared03.fact68 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact224 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic1 _ _ _ fact219 fact223 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact225 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact30 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact226 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h536 : Nonempty (ℕ → Bool) := inferInstance
  have h538 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h538
  have _h537 : Nonempty (sp6) := inferInstance
  propLogic135 _ _ _ fact225 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h541 : Nonempty (ℕ → Bool) := inferInstance
  have h543 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h543
  have _h542 : Nonempty (sp6) := inferInstance
  propLogic129 _ _ _ Shared03.fact88 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact228 : ZeroDimensionalSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact8 Shared02.fact215 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact229 : ZeroDimensionalSpace (sp3) :=
  propLogic130 _ _ _ Shared03.fact98 fact228 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact230 : ¬(ExtremallyDisconnected (sp3)) :=
  have h551 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h551
  have _h550 : Nonempty (sp6) := inferInstance
  propLogic70 _ _ Shared03.fact79 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact231 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h554 : Nonempty (ℕ → Bool) := inferInstance
  have h556 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h556
  have _h555 : Nonempty (sp6) := inferInstance
  propLogic136 _ _ _ Shared03.fact81 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact232 : CompactSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact2 Shared02.fact175 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact233 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ Shared01.fact2 Shared02.fact175 Shared01.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact234 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h563 : Nonempty (ℕ → Bool) := inferInstance
  have h565 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h565
  have _h564 : Nonempty (sp6) := inferInstance
  propLogic138 _ _ _ _ _ fact232 fact233 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact235 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact20 («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact236 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h570 : Nonempty (ℕ → Bool) := inferInstance
  have h572 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h572
  have _h571 : Nonempty (sp6) := inferInstance
  propLogic131 _ _ _ fact235 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact237 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic94 _ _ _ Shared02.fact191 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact238 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h577 : Nonempty (ℕ → Bool) := inferInstance
  have h579 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h579
  have _h578 : Nonempty (sp6) := inferInstance
  propLogic131 _ _ _ fact237 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact239 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic94 _ _ _ Shared02.fact182 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact240 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h584 : Nonempty (ℕ → Bool) := inferInstance
  have h586 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h586
  have _h585 : Nonempty (sp6) := inferInstance
  propLogic131 _ _ _ fact239 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact241 : ¬(PreconnectedSpace (sp3)) :=
  have _h589 : Nonempty (ℕ → Bool) := inferInstance
  have h591 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h591
  have _h590 : Nonempty (sp6) := inferInstance
  propLogic129 _ _ _ Shared03.fact54 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact242 : CompactSpace (sp3) :=
  propLogic130 _ _ _ Shared03.fact45 fact232 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact243 : ¬(SecondCountableTopology (sp7)) :=
  have _h597 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact23 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact244 : ¬(Finite (sp7)) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact245 : ¬(Countable (sp7)) :=
  have _h601 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h602 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ Shared01.fact16 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact246 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic18 _ _ _ Shared01.fact5 Shared03.fact42 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)) (h1 := h1) (h2 := h2))
private theorem fact247 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic18 _ _ _ Shared01.fact37 Shared03.fact97 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact248 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h609 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h610 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ Shared01.fact34 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact249 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  have _h613 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact15 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact250 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h616 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact10 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact251 : FirstCountableTopology (sp7) :=
  propLogic18 _ _ _ Shared01.fact4 Shared03.fact83 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact252 : FrechetUrysohnSpace (sp7) :=
  propLogic3 _ _ fact251 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact253 : SequentialSpace (sp7) :=
  propLogic97 _ _ _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact4 Shared03.fact89 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact254 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic99 _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact3 Shared01.fact19 Shared03.fact67 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact255 : TopologyByExample.RadialSpace (sp7) :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact256 : SeqCompactSpace (sp7) :=
  propLogic18 _ _ _ Shared01.fact22 Shared03.fact76 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact257 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h631 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h632 : Nonempty (ℕ → Bool) := inferInstance
  propLogic117 _ _ _ Shared01.fact27 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact258 : T2Space (sp7) :=
  propLogic18 _ _ _ Shared01.fact3 Shared03.fact73 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact259 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic28 _ _ _ fact258 fact256 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7)))
private theorem fact260 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h639 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact35 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact261 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic139 _ _ _ _ _ _ _ _ _ Shared01.fact35 Shared03.fact91 Shared03.fact83 Shared03.fact68 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact262 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic1 _ _ _ fact258 fact261 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact263 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h646 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h647 : Nonempty (ℕ → Bool) := inferInstance
  propLogic118 _ _ _ Shared01.fact30 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact264 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h650 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h651 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ Shared01.fact36 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact265 : ZeroDimensionalSpace (sp7) :=
  propLogic18 _ _ _ Shared01.fact8 Shared03.fact98 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact266 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h656 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared01.fact26 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact267 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h659 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h660 : Nonempty (ℕ → Bool) := inferInstance
  propLogic118 _ _ _ Shared01.fact28 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact268 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h663 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h664 : Nonempty (ℕ → Bool) := inferInstance
  propLogic119 _ _ _ _ _ Shared01.fact2 Shared01.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact269 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h667 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h668 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ Shared01.fact20 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact270 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic18 _ _ _ Shared01.fact0 Shared03.fact71 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact271 : TopologyByExample.CorsonCompactSpace (sp7) :=
  propLogic18 _ _ _ Shared01.fact1 Shared03.fact59 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact272 : ¬(PreconnectedSpace (sp7)) :=
  have _h675 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h676 : Nonempty (ℕ → Bool) := inferInstance
  propLogic96 _ _ _ Shared01.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact273 : CompactSpace (sp7) :=
  propLogic18 _ _ _ Shared01.fact2 Shared03.fact45 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact274 : ¬(Finite (sp6)) :=
  propLogic96 _ _ _ Shared01.fact24 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact275 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact203 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact276 : FrechetUrysohnSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact17 Shared02.fact197 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact277 : TopologyByExample.RadialSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact21 Shared02.fact209 («conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact278 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic117 _ _ _ Shared01.fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact279 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic101 _ _ _ Shared01.fact14 Shared02.fact178 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact280 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact6 Shared02.fact203 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact281 : CompletelyNormalSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact7 Shared02.fact177 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact282 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact36 («conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact283 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic96 _ _ _ Shared01.fact26 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact284 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact28 («conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact285 : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic6 _ _ Shared01.fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact286 : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic6 _ _ fact285 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact287 : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic130 _ _ _ Shared01.fact8 fact286 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact288 : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic6 _ _ fact287 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact289 : TotallyDisconnectedSpace (sp6) :=
  propLogic98 _ _ _ fact288 Shared02.fact205 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact290 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic5 _ _ Shared01.fact34 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact291 : ¬(DiscreteTopology (sp6)) :=
  propLogic96 _ _ _ fact290 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact292 : ¬(PreconnectedSpace (sp6)) :=
  propLogic19 _ _ _ fact289 fact291 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
-- 0000000001101100000010000000: sum(product(alexandroff-duplicate-cantor, franklin-compact), fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(Finite (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact0, fact2, fact3, fact4, fact5, fact1, fact6, fact7, fact10, fact12, fact14, fact15, fact17, fact18, fact21, fact22, fact24, fact26, fact27, fact29, fact31, fact32, fact33, fact35, fact36, fact38, fact40, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1062400 : Nat).testBit i.val) :=
  Core.mk_realises 1062400 (dec_false fact0) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact1) (dec_false fact6) (dec_false fact7) (dec_false fact10) (dec_true fact12) (dec_true fact14) (dec_false fact15) (dec_true fact17) (dec_true fact18) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact27) (dec_false fact29) (dec_true fact31) (dec_false fact32) (dec_false fact33) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact42, fact43⟩, realises28⟩
-- 0001000000011100000000000001: wedge(connected-lexicographic-cube-kappa, alexandroff-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) := ⟨fact47, fact49, fact50, fact51, fact52, fact48, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact72, fact73, fact74, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  Core.mk_realises 134232072 (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_false fact52) (dec_false fact48) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_true fact59) (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_true fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), inferInstance, ⟨fact79, fact68⟩, realises71⟩
-- 0011000000011100010010000000: sum(alexandroff-duplicate-cantor, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact80, fact82, fact83, fact84, fact85, fact81, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  Core.mk_realises 1193996 (dec_false fact80) (dec_false fact82) (dec_true fact83) (dec_true fact84) (dec_false fact85) (dec_false fact81) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact108, fact109⟩, realises104⟩
-- 0011000001101100000010000000: product(alexandroff-duplicate-cantor, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact9, fact11, fact13, fact8, fact16, fact119, fact20, fact120, fact23, fact25, fact121, fact28, fact30, fact122, fact123, fact124, fact125, fact37, fact39, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  Core.mk_realises 1062412 (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact9) (dec_true fact11) (dec_true fact13) (dec_false fact8) (dec_true fact16) (dec_true fact119) (dec_false fact20) (dec_false fact120) (dec_false fact23) (dec_false fact25) (dec_false fact121) (dec_false fact28) (dec_true fact30) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact37) (dec_false fact39) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact34, fact19⟩, realises110⟩
-- 0011000011111100000000000001: wedge(alexandroff-square, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) := ⟨fact128, fact130, fact131, fact132, fact133, fact129, fact134, fact135, fact136, fact138, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact153, fact154, fact155, fact156, fact157, fact158, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233868 : Nat).testBit i.val) :=
  Core.mk_realises 134233868 (dec_false fact128) (dec_false fact130) (dec_true fact131) (dec_true fact132) (dec_false fact133) (dec_false fact129) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_true fact138) (dec_true fact140) (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233868 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)), inferInstance, ⟨fact160, fact151⟩, realises113⟩
-- 0011000011111100000000000110: product(alexandroff-square, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(Finite ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) := ⟨fact162, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact172, fact173, fact174, fact175, fact176, fact177, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact171, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) = (fun i ↦ (100679436 : Nat).testBit i.val) :=
  Core.mk_realises 100679436 (dec_false fact162) (dec_false fact164) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_true fact175) (dec_true fact176) (dec_true fact177) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_true fact171) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679436 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)), inferInstance, ⟨fact192, fact178⟩, realises116⟩
-- 0011000011111100000000000111: alexandroff-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(Finite TopologyByExample.AlexandroffSquare)) ∧ (¬(Countable TopologyByExample.AlexandroffSquare)) ∧ (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.AlexandroffSquare)) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) ∧ (SequentialSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) ∧ (SeqCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) ∧ (PreconnectedSpace TopologyByExample.AlexandroffSquare) := ⟨Shared02.fact20, fact163, Shared02.fact2, Shared02.fact34, Shared02.fact30, Shared02.fact25, Shared02.fact12, Shared02.fact18, Shared02.fact22, fact137, fact139, Shared02.fact31, Shared02.fact8, Shared02.fact23, Shared02.fact9, Shared02.fact27, Shared02.fact24, Shared02.fact4, Shared02.fact26, Shared02.fact33, Shared02.fact35, Shared02.fact17, Shared02.fact21, Shared02.fact29, Shared02.fact15, Shared02.fact10, Shared02.fact11, Shared02.fact6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow (TopologyByExample.AlexandroffSquare) = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  Core.mk_realises 234897164 (dec_false Shared02.fact20) (dec_false fact163) (dec_true Shared02.fact2) (dec_true Shared02.fact34) (dec_false Shared02.fact30) (dec_false Shared02.fact25) (dec_false Shared02.fact12) (dec_false Shared02.fact18) (dec_true Shared02.fact22) (dec_true fact137) (dec_true fact139) (dec_true Shared02.fact31) (dec_true Shared02.fact8) (dec_true Shared02.fact23) (dec_false Shared02.fact9) (dec_false Shared02.fact27) (dec_false Shared02.fact24) (dec_false Shared02.fact4) (dec_false Shared02.fact26) (dec_false Shared02.fact33) (dec_false Shared02.fact35) (dec_false Shared02.fact17) (dec_false Shared02.fact21) (dec_false Shared02.fact29) (dec_false Shared02.fact15) (dec_true Shared02.fact10) (dec_true Shared02.fact11) (dec_true Shared02.fact6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffSquare), inferInstance, ⟨Shared02.fact3, Shared02.fact7⟩, realises117⟩
-- 0011000111111100000010000000: product(cantor-set, sum(alexandroff-duplicate-cantor, double-arrow))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(Finite ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(Countable ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (Cardinal.mk ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (SequentialSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (SeqCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), @OrderTopology ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) := ⟨fact195, fact196, fact198, fact200, fact202, fact204, fact206, fact208, fact209, fact211, fact213, fact214, fact216, fact217, fact220, fact222, fact224, fact223, fact226, fact227, fact229, fact230, fact231, fact234, fact236, fact238, fact240, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) = (fun i ↦ (1064844 : Nat).testBit i.val) :=
  Core.mk_realises 1064844 (dec_false fact195) (dec_false fact196) (dec_true fact198) (dec_true fact200) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_true fact208) (dec_true fact209) (dec_true fact211) (dec_true fact213) (dec_true fact214) (dec_true fact216) (dec_true fact217) (dec_false fact220) (dec_false fact222) (dec_false fact224) (dec_false fact223) (dec_false fact226) (dec_false fact227) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064844 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), inferInstance, ⟨fact242, fact219⟩, realises138⟩
-- 0011000111111100000010000110: product(alexandroff-duplicate-cantor, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) := ⟨fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact259, fact260, fact262, fact261, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) = (fun i ↦ (101728140 : Nat).testBit i.val) :=
  Core.mk_realises 101728140 (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_true fact252) (dec_true fact253) (dec_true fact254) (dec_true fact255) (dec_true fact256) (dec_true fact257) (dec_false fact259) (dec_false fact260) (dec_false fact262) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true fact271) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728140 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)), inferInstance, ⟨fact273, fact258⟩, realises140⟩
-- 0011000111111100110010000000: sum(alexandroff-duplicate-cantor, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact274, fact275, fact197, fact199, fact201, fact203, fact205, fact207, fact276, fact210, fact212, fact277, fact215, fact278, fact279, fact221, fact280, fact281, fact225, fact282, fact228, fact283, fact284, fact233, fact235, fact237, fact239, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  Core.mk_realises 1261452 (dec_false fact274) (dec_false fact275) (dec_true fact197) (dec_true fact199) (dec_false fact201) (dec_false fact203) (dec_false fact205) (dec_true fact207) (dec_true fact276) (dec_true fact210) (dec_true fact212) (dec_true fact277) (dec_true fact215) (dec_true fact278) (dec_false fact279) (dec_false fact221) (dec_true fact280) (dec_true fact281) (dec_false fact225) (dec_false fact282) (dec_true fact228) (dec_false fact283) (dec_false fact284) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact232, fact218⟩, realises148⟩
-- 0011000111111100110010000110: alexandroff-duplicate-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) := ⟨Shared01.fact24, Shared01.fact16, Shared01.fact5, Shared01.fact37, Shared01.fact34, Shared01.fact15, Shared01.fact10, Shared01.fact4, Shared01.fact17, Shared01.fact18, Shared01.fact19, Shared01.fact21, Shared01.fact22, Shared01.fact27, Shared01.fact14, Shared01.fact35, Shared01.fact6, Shared01.fact7, Shared01.fact30, Shared01.fact36, Shared01.fact8, Shared01.fact26, Shared01.fact28, Shared01.fact33, Shared01.fact20, Shared01.fact0, Shared01.fact1, Shared01.fact13⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.AlexandroffDuplicateCantor.Space) = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  Core.mk_realises 101924748 (dec_false Shared01.fact24) (dec_false Shared01.fact16) (dec_true Shared01.fact5) (dec_true Shared01.fact37) (dec_false Shared01.fact34) (dec_false Shared01.fact15) (dec_false Shared01.fact10) (dec_true Shared01.fact4) (dec_true Shared01.fact17) (dec_true Shared01.fact18) (dec_true Shared01.fact19) (dec_true Shared01.fact21) (dec_true Shared01.fact22) (dec_true Shared01.fact27) (dec_false Shared01.fact14) (dec_false Shared01.fact35) (dec_true Shared01.fact6) (dec_true Shared01.fact7) (dec_false Shared01.fact30) (dec_false Shared01.fact36) (dec_true Shared01.fact8) (dec_false Shared01.fact26) (dec_false Shared01.fact28) (dec_false Shared01.fact33) (dec_false Shared01.fact20) (dec_true Shared01.fact0) (dec_true Shared01.fact1) (dec_false Shared01.fact13)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicateCantor.Space), inferInstance, ⟨Shared01.fact2, Shared01.fact3⟩, realises150⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
