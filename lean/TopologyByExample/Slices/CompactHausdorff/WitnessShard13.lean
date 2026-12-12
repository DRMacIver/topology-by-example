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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
import TopologyByExample.Spaces.NovakCompleteNormal
import TopologyByExample.Spaces.NovakPair
import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
import TopologyByExample.Theorems.PolishSpacesCore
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
import TopologyByExample.Theorems.UltrafilterCardinalities
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := (OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp1 := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp2 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp3 := (TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp4 := ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)
private noncomputable abbrev sp5 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp6 := OnePoint TopologyByExample.RationalSequence
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (Ultrafilter ℕ)
private theorem fact0 : ¬(Finite (sp4)) :=
  propLogic96 _ _ _ Shared03.fact68 («conditional_rule.sum-finite» (X := (sp5)) (Y := (Circle)))
private theorem fact1 : ¬(Countable (sp4)) :=
  propLogic96 _ _ _ Shared03.fact55 («conditional_rule.sum-countable» (X := (sp5)) (Y := (Circle)))
private theorem fact2 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic43 _ _ Shared00.fact220 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact3 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact217 fact2 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact4 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ fact3 Shared03.fact45 («conditional_rule.sum-cardinality-at-most-c» (X := (sp5)) (Y := (Circle)))
private theorem fact5 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic119 _ _ _ Shared02.fact284 Shared00.fact237 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact6 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic100 _ _ _ fact5 Shared03.fact80 («conditional_rule.sum-weight-at-most-c» (X := (sp5)) (Y := (Circle)))
private theorem fact7 : ¬(FirstCountableTopology (sp6)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
private theorem fact8 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (sp6)))
private theorem fact9 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic88 _ _ _ fact8 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact10 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic98 _ _ _ fact9 («conditional_rule.sum-metrizable» (X := (sp5)) (Y := (Circle)))
private theorem fact11 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic43 _ _ Shared00.fact215 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
private theorem fact12 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact20 fact11 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact13 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic100 _ _ _ fact12 Shared03.fact57 («conditional_rule.sum-separable» (X := (sp5)) (Y := (Circle)))
private theorem fact14 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ Shared00.fact215 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact15 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic43 _ _ fact14 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact16 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic119 _ _ _ Shared01.fact21 fact15 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact17 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ fact16 Shared03.fact58 («conditional_rule.sum-countable-chain-condition» (X := (sp5)) (Y := (Circle)))
private theorem fact18 : ¬(FirstCountableTopology (sp5)) :=
  propLogic88 _ _ _ fact7 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact19 : ¬(FirstCountableTopology (sp4)) :=
  propLogic98 _ _ _ fact18 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (Circle)))
private theorem fact20 : FrechetUrysohnSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact36 Shared00.fact223 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact21 : FrechetUrysohnSpace (sp4) :=
  propLogic100 _ _ _ fact20 Shared03.fact71 («conditional_rule.sum-frechet-urysohn» (X := (sp5)) (Y := (Circle)))
private theorem fact22 : SequentialSpace (sp6) :=
  propLogic1 _ _ Shared00.fact223 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp6)))
private theorem fact23 : SequentialSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact45 fact22 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact24 : SequentialSpace (sp4) :=
  propLogic100 _ _ _ fact23 Shared03.fact77 («conditional_rule.sum-sequential» (X := (sp5)) (Y := (Circle)))
private theorem fact25 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp6)))
private theorem fact26 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact255 fact25 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact27 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic100 _ _ _ fact26 Shared03.fact61 («conditional_rule.sum-countable-tightness» (X := (sp5)) (Y := (Circle)))
private theorem fact28 : TopologyByExample.RadialSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact43 Shared00.fact225 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact29 : TopologyByExample.RadialSpace (sp4) :=
  propLogic100 _ _ _ fact28 Shared03.fact74 («conditional_rule.sum-radial» (X := (sp5)) (Y := (Circle)))
private theorem fact30 : SeqCompactSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact241 Shared00.fact228 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact31 : SeqCompactSpace (sp4) :=
  propLogic100 _ _ _ fact30 Shared03.fact78 («conditional_rule.sum-sequentially-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact32 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic102 _ _ _ Shared03.fact69 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp5)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic121 _ _ _ Shared01.fact11 Shared00.fact222 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact34 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic103 _ _ _ fact33 Shared03.fact49 («conditional_rule.sum-contains-beta-nat» (X := (sp5)) (Y := (Circle)))
private theorem fact35 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ Shared00.fact215 Shared00.fact216 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact36 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact37 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic42 _ _ fact36 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact38 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic88 _ _ _ fact37 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact39 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic98 _ _ _ fact38 («conditional_rule.sum-perfectly-normal» (X := (sp5)) (Y := (Circle)))
private theorem fact40 : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact41 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic42 _ _ fact40 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact42 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic88 _ _ _ fact41 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact43 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic98 _ _ _ fact42 («conditional_rule.sum-hereditarily-paracompact» (X := (sp5)) (Y := (Circle)))
private theorem fact44 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic88 _ _ _ Shared00.fact218 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact45 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic98 _ _ _ fact44 («conditional_rule.sum-completely-normal» (X := (sp5)) (Y := (Circle)))
private theorem fact46 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
private theorem fact47 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic88 _ _ _ fact46 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic98 _ _ _ fact47 («conditional_rule.sum-hereditarily-separable» (X := (sp5)) (Y := (Circle)))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact76 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (Circle)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact81 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (Circle)))
private theorem fact51 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic96 _ _ _ Shared03.fact67 («conditional_rule.sum-extremally-disconnected» (X := (sp5)) (Y := (Circle)))
private theorem fact52 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact70 («conditional_rule.sum-f-space» (X := (sp5)) (Y := (Circle)))
private theorem fact53 : CompactSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact218 Shared00.fact214 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact54 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic104 _ _ _ _ _ fact53 Shared03.fact41 Shared03.fact52 («conditional_rule.sum-linearly-orderable-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact55 : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic13 _ _ Shared00.fact219 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem fact56 : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact57 : ¬(Countable (sp6)) :=
  propLogic69 _ _ fact56 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence)))
private theorem fact58 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic8 _ _ _ Shared00.fact227 fact57 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (sp6)))
private theorem fact59 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic88 _ _ _ fact58 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact60 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic98 _ _ _ fact59 («conditional_rule.sum-dyadic» (X := (sp5)) (Y := (Circle)))
private theorem fact61 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic5 _ _ _ fact15 fact8 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp6)) (h2 := h2))
private theorem fact62 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic88 _ _ _ fact61 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact63 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic98 _ _ _ fact62 («conditional_rule.sum-eberlein-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact64 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic20 _ _ _ fact11 fact8 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp6)))
private theorem fact65 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic88 _ _ _ fact64 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact66 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic98 _ _ _ fact65 («conditional_rule.sum-corson-compact» (X := (sp5)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67 : Nonempty (ℕ → Bool) := by
  have h133 : Nonempty (ℕ → Bool) := inferInstance
  exact h133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition68 : Nonempty (sp5) := by
  have h134 : Nonempty (ℕ → Bool) := condition67
  let : Nonempty (ℕ → Bool) := h134
  have h132 : Nonempty (sp5) := inferInstance
  exact h132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition69 : Nonempty Circle := by
  have h136 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h136
private theorem fact70 : ¬(PreconnectedSpace (sp4)) :=
  have _h135 : Nonempty (sp5) := condition68
  have _h137 : Nonempty Circle := condition69
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (Circle)))
private theorem fact71 : CompactSpace (sp4) :=
  propLogic100 _ _ _ fact53 Shared03.fact41 («conditional_rule.sum-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact72 : T2Space (sp5) :=
  propLogic119 _ _ _ Shared03.fact237 Shared00.fact233 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact73 : T2Space (sp4) :=
  propLogic100 _ _ _ fact72 Shared03.fact43 («conditional_rule.sum-t2» (X := (sp5)) (Y := (Circle)))
private theorem fact74 : ¬(Finite (sp5)) :=
  propLogic78 _ _ _ Shared01.fact33 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact75 : ¬(Countable (sp5)) :=
  propLogic78 _ _ _ Shared01.fact16 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact76 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic120 _ _ _ Shared01.fact40 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact77 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic78 _ _ _ Shared03.fact270 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact78 : ZeroDimensionalSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact276 Shared00.fact241 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact79 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic78 _ _ _ Shared01.fact31 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact80 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic78 _ _ _ Shared01.fact32 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact81 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact218 Shared00.fact214 Shared00.fact224 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact82 : TotallyDisconnectedSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact52 Shared00.fact234 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact83 : ¬(DiscreteTopology (sp5)) :=
  propLogic78 _ _ _ Shared03.fact235 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact84 : ¬(PreconnectedSpace (sp5)) :=
  propLogic20 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact85 : ¬(Finite (sp7)) :=
  propLogic78 _ _ _ Shared01.fact33 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact86 : ¬(Countable (sp7)) :=
  propLogic78 _ _ _ Shared01.fact16 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact87 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
private theorem fact88 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
private theorem fact89 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ fact87 fact88 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
private theorem fact90 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic88 _ _ _ fact89 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact91 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
private theorem fact92 : T2Space (Ultrafilter ℕ) := inferInstance
private theorem fact93 : CompactSpace (Ultrafilter ℕ) := inferInstance
private theorem fact94 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
private theorem fact95 : RegularSpace (Ultrafilter ℕ) :=
  propLogic18 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
private theorem fact96 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic31 _ _ _ fact91 fact95 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)))
private theorem fact97 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic119 _ _ _ Shared02.fact284 fact96 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact98 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
private theorem fact99 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact100 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)))
private theorem fact101 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic88 _ _ _ fact100 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact102 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic119 _ _ _ Shared01.fact20 fact91 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact103 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)))
private theorem fact104 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic119 _ _ _ Shared01.fact21 fact103 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact105 : T1Space (Ultrafilter ℕ) :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
private theorem fact106 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic14 _ _ _ _ fact93 fact105 fact89 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
private theorem fact107 : ¬(FirstCountableTopology (sp7)) :=
  propLogic88 _ _ _ fact106 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact108 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
private theorem fact109 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic16 _ _ _ _ fact93 fact92 fact108 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact110 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)))
private theorem fact111 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic88 _ _ _ fact110 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact112 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
private theorem fact113 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic5 _ _ _ fact112 fact108 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact114 : ¬(SequentialSpace (sp7)) :=
  propLogic88 _ _ _ fact113 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact115 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
private theorem fact116 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
private theorem fact117 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
private theorem fact118 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact117 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
private theorem fact119 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic58 _ _ _ _ _ fact116 fact93 fact92 fact118 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
private theorem fact120 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic13 _ _ fact119 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact121 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic88 _ _ _ fact120 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact122 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic88 _ _ _ fact109 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact123 : ¬(SeqCompactSpace (sp7)) :=
  propLogic88 _ _ _ fact108 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact124 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic120 _ _ _ Shared01.fact40 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact125 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic142 _ _ _ fact119 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact126 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic88 _ _ _ fact99 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact127 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic8 _ _ _ fact92 fact98 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact128 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic88 _ _ _ fact127 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact129 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic88 _ _ _ fact98 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact130 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact131 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic88 _ _ _ fact130 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact132 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic78 _ _ _ Shared03.fact270 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact133 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic23 _ _ _ fact115 fact92 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
private theorem fact134 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
private theorem fact135 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic39 _ _ _ _ fact92 fact134 fact94 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
private theorem fact136 : ZeroDimensionalSpace (sp7) :=
  propLogic119 _ _ _ Shared03.fact276 fact135 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact137 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic78 _ _ _ Shared01.fact31 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact138 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic78 _ _ _ Shared01.fact32 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h261 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h260 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) fact98 h261
  exact h260
private theorem fact140 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact218 fact93 fact139 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact141 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic50 _ _ _ fact115 fact92 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
private theorem fact142 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic12 _ _ fact141 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)))
private theorem fact143 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic68 _ _ _ fact118 fact142 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact144 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic88 _ _ _ fact143 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact145 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic5 _ _ _ fact103 fact100 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact146 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic88 _ _ _ fact145 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact147 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic20 _ _ _ fact91 fact100 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)))
private theorem fact148 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic88 _ _ _ fact147 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact149 : TotallyDisconnectedSpace (sp7) :=
  propLogic119 _ _ _ Shared01.fact52 fact134 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact150 : ¬(DiscreteTopology (sp7)) :=
  propLogic78 _ _ _ Shared03.fact235 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact151 : ¬(PreconnectedSpace (sp7)) :=
  propLogic20 _ _ _ fact149 fact150 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp7)))
private theorem fact152 : CompactSpace (sp7) :=
  propLogic119 _ _ _ Shared03.fact218 fact93 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact153 : T2Space (sp7) :=
  propLogic119 _ _ _ Shared03.fact237 fact92 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact154 : ¬(Finite (sp3)) :=
  propLogic78 _ _ _ Shared02.fact173 («conditional_rule.sum-finite» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact155 : ¬(Countable (sp3)) :=
  propLogic78 _ _ _ Shared02.fact167 («conditional_rule.sum-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact156 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact152 Shared03.fact151 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact157 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic119 _ _ _ Shared02.fact184 Shared03.fact203 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact158 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact160 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact159 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic88 _ _ _ Shared03.fact198 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact160 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ _ Shared03.fact167 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact161 : ¬(FirstCountableTopology (sp3)) :=
  propLogic78 _ _ _ Shared02.fact176 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact162 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact164 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact163 : ¬(SequentialSpace (sp3)) :=
  propLogic88 _ _ _ Shared03.fact160 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact164 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic88 _ _ _ Shared03.fact175 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact165 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact183 («conditional_rule.sum-radial» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact166 : SeqCompactSpace (sp3) :=
  propLogic119 _ _ _ Shared02.fact177 Shared03.fact200 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact167 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic120 _ _ _ Shared02.fact178 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact168 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic121 _ _ _ Shared02.fact163 Shared03.fact159 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact169 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact182 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact170 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact179 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact171 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact154 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact172 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact166 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact173 : TopologyByExample.ScatteredSpace (sp3) :=
  propLogic119 _ _ _ Shared02.fact155 Shared03.fact197 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact174 : ZeroDimensionalSpace (sp3) :=
  propLogic119 _ _ _ Shared02.fact185 Shared03.fact206 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact175 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic78 _ _ _ Shared02.fact175 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact176 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact174 («conditional_rule.sum-f-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact177 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared02.fact153 Shared03.fact152 Shared02.fact180 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact178 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact159 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact179 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact172 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact180 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact165 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition181 : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h344 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h346 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h346
private theorem fact183 : ¬(PreconnectedSpace (sp3)) :=
  have _h345 : Nonempty TopologyByExample.FranklinCompact.Space := condition181
  have _h347 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition182
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact184 : CompactSpace (sp3) :=
  propLogic119 _ _ _ Shared02.fact153 Shared03.fact152 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact185 : T2Space (sp3) :=
  propLogic119 _ _ _ Shared02.fact156 Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact186 : ¬(Finite (sp0)) :=
  propLogic109 _ _ _ Shared03.fact187 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact187 : ¬(Countable (sp0)) :=
  propLogic109 _ _ _ Shared03.fact166 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact188 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic193 _ _ _ Shared03.fact151 Shared01.fact253 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact189 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic193 _ _ _ Shared03.fact203 Shared01.fact265 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact190 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact194 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact191 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact198 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact192 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic109 _ _ _ Shared03.fact167 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact193 : ¬(FirstCountableTopology (sp0)) :=
  propLogic109 _ _ _ Shared03.fact174 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact194 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact161 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact195 : ¬(SequentialSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact160 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact196 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact175 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact197 : TopologyByExample.RadialSpace (sp0) :=
  propLogic193 _ _ _ Shared03.fact195 Shared01.fact263 («conditional_rule.sum-radial» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact198 : SeqCompactSpace (sp0) :=
  propLogic193 _ _ _ Shared03.fact200 Shared01.fact257 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact199 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic114 _ _ _ Shared03.fact185 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact200 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic194 _ _ _ Shared03.fact159 Shared01.fact258 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact201 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact193 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact202 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact189 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact203 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic111 _ _ _ Shared01.fact255 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact204 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact191 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact205 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic193 _ _ _ Shared03.fact197 Shared01.fact264 («conditional_rule.sum-scattered» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact206 : ZeroDimensionalSpace (sp0) :=
  propLogic193 _ _ _ Shared03.fact206 Shared01.fact266 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact207 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic109 _ _ _ Shared03.fact182 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact208 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact186 («conditional_rule.sum-f-space» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact209 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic125 _ _ _ _ _ Shared03.fact152 Shared01.fact254 Shared01.fact262 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact210 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact176 («conditional_rule.sum-dyadic» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact211 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact177 («conditional_rule.sum-eberlein-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact212 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact162 («conditional_rule.sum-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition213 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h410 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition214 : Nonempty ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) := by
  have h411 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition213
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h411
  have h412 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition213
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h412
  have h409 : Nonempty ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  exact h409
private theorem fact215 : ¬(PreconnectedSpace (sp0)) :=
  have _h408 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition182
  have _h413 : Nonempty ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) := condition214
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact216 : CompactSpace (sp0) :=
  propLogic193 _ _ _ Shared03.fact152 Shared01.fact254 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact217 : T2Space (sp0) :=
  propLogic193 _ _ _ Shared03.fact183 Shared01.fact256 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact218 : ¬(Finite (sp1)) :=
  propLogic78 _ _ _ Shared00.fact95 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact219 : ¬(Countable (sp1)) :=
  propLogic78 _ _ _ Shared03.fact222 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact220 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic78 _ _ _ Shared03.fact212 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact221 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic78 _ _ _ Shared03.fact211 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact222 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic78 _ _ _ Shared03.fact250 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact223 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic78 _ _ _ Shared03.fact263 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact224 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic78 _ _ _ Shared03.fact251 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact225 : ¬(FirstCountableTopology (sp1)) :=
  propLogic78 _ _ _ Shared03.fact223 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact226 : FrechetUrysohnSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact256 Shared00.fact223 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact227 : SequentialSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact257 fact22 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact228 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact258 fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact229 : TopologyByExample.RadialSpace (sp1) :=
  propLogic119 _ _ _ Shared00.fact105 Shared00.fact225 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact230 : SeqCompactSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact242 Shared00.fact228 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact231 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic120 _ _ _ Shared00.fact98 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact232 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic121 _ _ _ Shared02.fact346 Shared00.fact222 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact233 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic78 _ _ _ Shared03.fact224 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact234 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic88 _ _ _ fact41 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact235 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic88 _ _ _ Shared00.fact218 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact236 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic78 _ _ _ Shared03.fact264 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact237 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact221 Shared00.fact227 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact238 : ZeroDimensionalSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact279 Shared00.fact241 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact239 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic78 _ _ _ Shared00.fact97 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact240 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic78 _ _ _ Shared00.fact99 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact241 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared03.fact209 Shared00.fact214 Shared03.fact266 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact242 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic78 _ _ _ Shared03.fact249 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact243 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic88 _ _ _ fact61 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact244 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic88 _ _ _ fact64 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact245 : TotallyDisconnectedSpace (sp1) :=
  propLogic119 _ _ _ Shared00.fact107 Shared00.fact234 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact246 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic5 _ _ _ Shared03.fact209 Shared00.fact95 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact247 : ¬(DiscreteTopology (sp1)) :=
  propLogic78 _ _ _ fact246 («conditional_rule.sum-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact248 : ¬(PreconnectedSpace (sp1)) :=
  propLogic20 _ _ _ fact245 fact247 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)))
private theorem fact249 : CompactSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact209 Shared00.fact214 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact250 : T2Space (sp1) :=
  propLogic119 _ _ _ Shared03.fact210 Shared00.fact233 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact251 : ¬(Finite (sp2)) :=
  propLogic98 _ _ _ Shared01.fact192 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact252 : ¬(Countable (sp2)) :=
  propLogic98 _ _ _ Shared01.fact181 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact253 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared02.fact219 fact2 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact254 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic100 _ _ _ Shared02.fact285 Shared00.fact237 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact255 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact256 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact256 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact271 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact257 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared02.fact257 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact258 : ¬(FirstCountableTopology (sp2)) :=
  propLogic98 _ _ _ Shared02.fact227 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact259 : FrechetUrysohnSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact264 Shared00.fact223 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact260 : SequentialSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact265 fact22 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact261 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact266 fact25 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact262 : TopologyByExample.RadialSpace (sp2) :=
  propLogic100 _ _ _ Shared01.fact201 Shared00.fact225 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact263 : SeqCompactSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact247 Shared00.fact228 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact264 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic106 _ _ _ Shared01.fact195 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact265 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic103 _ _ _ Shared01.fact178 Shared00.fact222 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact266 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact228 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact267 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic96 _ _ _ fact41 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact268 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic96 _ _ _ Shared00.fact218 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact269 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact272 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact270 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic100 _ _ _ Shared01.fact202 Shared00.fact227 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact271 : ZeroDimensionalSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact289 Shared00.fact241 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact272 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic98 _ _ _ Shared01.fact194 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact273 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic98 _ _ _ Shared01.fact196 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact274 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared02.fact224 Shared00.fact214 Shared02.fact275 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact275 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic98 _ _ _ Shared01.fact191 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact276 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic96 _ _ _ fact61 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact277 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic96 _ _ _ fact64 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact278 : TotallyDisconnectedSpace (sp2) :=
  propLogic100 _ _ _ Shared01.fact204 Shared00.fact234 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact279 : ¬(DiscreteTopology (sp2)) :=
  propLogic98 _ _ _ Shared01.fact190 («conditional_rule.sum-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact280 : ¬(PreconnectedSpace (sp2)) :=
  propLogic20 _ _ _ fact278 fact279 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp2)))
private theorem fact281 : CompactSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact224 Shared00.fact214 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact282 : T2Space (sp2) :=
  propLogic100 _ _ _ Shared02.fact242 Shared00.fact233 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact283 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.not_pseudocompactSpace
private theorem fact284 : ¬(CountablyCompactSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact285 : ¬(CompactSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact286 : ¬(Finite TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact287 : ¬(Finite (sp6)) :=
  propLogic69 _ _ fact286 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.RationalSequence)))
private theorem fact288 : FirstCountableTopology TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instFirstCountableTopology
private theorem fact289 : FrechetUrysohnSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RationalSequence)))
private theorem fact290 : SequentialSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RationalSequence)))
private theorem fact291 : ¬(TopologyByExample.FullyT4Space TopologyByExample.RationalSequence) :=
  propLogic4 _ _ Shared00.fact217 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact292 : ¬(DiscreteTopology TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.RationalSequence)))
private theorem fact293 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) :=
  propLogic27 _ _ _ fact290 fact292 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact294 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RationalSequence :=
  propLogic29 _ _ _ Shared00.fact230 fact293 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact295 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.RationalSequence)))
private theorem fact296 : ¬(ExtremallyDisconnected TopologyByExample.RationalSequence) :=
  propLogic20 _ _ _ Shared00.fact229 fact293 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact297 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic42 _ _ fact296 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.RationalSequence)))
private theorem fact298 : CompletelyRegularSpace (sp6) :=
  propLogic86 _ _ _ _ Shared00.fact229 Shared00.fact232 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
private theorem fact299 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic145 _ _ _ _ fact298 fact15 fact297 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (sp6)) (h3 := h3))
private theorem fact300 : ¬(DiscreteTopology (sp6)) :=
  propLogic53 _ _ fact285 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact301 : ¬(PreconnectedSpace (sp6)) :=
  propLogic20 _ _ _ Shared00.fact234 fact300 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
private theorem fact302 : ¬(IndiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ Shared03.fact301 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact303 : ¬(PreconnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic20 _ _ _ Shared03.fact314 fact302 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact304 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
private theorem fact305 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
private theorem fact306 : ¬(PreconnectedSpace (Ultrafilter ℕ)) :=
  propLogic20 _ _ _ fact134 fact305 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
private theorem fact307 : Subsingleton Unit := inferInstance
private theorem fact308 : Finite Unit :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
private theorem fact309 : Countable Unit :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Unit)))
private theorem fact310 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
private theorem fact311 : SecondCountableTopology Unit :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
private theorem fact312 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
private theorem fact313 : T0Space Unit :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
private theorem fact314 : Cardinal.mk Unit ≤ Cardinal.continuum :=
  propLogic18 _ _ _ fact311 fact313 (fun _ _ ↦ «conditional_rule.second-countable-t0-implies-cardinality-at-most-c» (X := (Unit)))
private theorem fact315 : TopologyByExample.WeightAtMostContinuum Unit :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Unit)))
private theorem fact316 : DiscreteTopology Unit :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
private theorem fact317 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit)))
private theorem fact318 : TopologicalSpace.SeparableSpace Unit :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
private theorem fact319 : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Unit)))
private theorem fact320 : FirstCountableTopology Unit :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
private theorem fact321 : FrechetUrysohnSpace Unit :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Unit)))
private theorem fact322 : TopologyByExample.ScottTopologySpace Unit :=
  propLogic1 _ _ fact308 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Unit)))
private theorem fact323 : SequentialSpace Unit :=
  propLogic23 _ _ _ fact309 fact322 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (Unit)))
private theorem fact324 : TopologyByExample.HereditarilySeparableSpace Unit :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Unit)))
private theorem fact325 : TopologyByExample.CountablyTightSpace Unit :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h625 : (DiscreteTopology Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      let : DiscreteTopology Unit := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h624 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic1 (DiscreteTopology Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) fact316 h625
    exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : TopologyByExample.RadialSpace Unit := by
  first
  | infer_instance
  |
    have h626 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → (TopologyByExample.RadialSpace Unit) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace Unit)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace Unit)
    have h623 : TopologyByExample.RadialSpace Unit := propLogic1 (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) (TopologyByExample.RadialSpace Unit) fact326 h626
    exact h623
private theorem fact328 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
private theorem fact329 : SeqCompactSpace Unit :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
private theorem fact330 : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) :=
  propLogic13 _ _ fact308 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Unit)))
private theorem fact331 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
private theorem fact332 : T2Space Unit :=
  propLogic1 _ _ fact331 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
private theorem fact333 : ¬(TopologyByExample.ContainsBetaNat Unit) :=
  propLogic2 _ _ _ fact332 fact329 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Unit)))
private theorem fact334 : PerfectlyNormalSpace Unit :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
private theorem fact335 : TopologyByExample.HereditarilyParacompactSpace Unit :=
  propLogic1 _ _ fact308 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (Unit)))
private theorem fact336 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
private theorem fact337 : TopologyByExample.ScatteredSpace Unit :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact338 : ZeroDimensionalSpace Unit :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact339 : ExtremallyDisconnected Unit :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
private theorem fact340 : TopologyByExample.FSpace Unit :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (Unit)))
private theorem fact341 : TopologyByExample.DyadicSpace Unit :=
  propLogic18 _ _ _ fact308 fact332 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (Unit)))
private theorem fact342 : TopologyByExample.EberleinCompactSpace Unit :=
  propLogic18 _ _ _ fact308 fact332 (fun _ _ ↦ «conditional_rule.finite-t2-implies-eberlein-compact» (X := (Unit)))
private theorem fact343 : TopologyByExample.CorsonCompactSpace Unit :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Unit)))
private theorem fact344 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
private theorem fact345 : PreconnectedSpace Unit :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact346 : CompactSpace Unit :=
  propLogic48 _ _ _ fact344 fact310 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
-- 0011011011111100000000000000: sum(sum(cantor-set, rational-sequence-compactification), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(Finite (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(Countable (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (Cardinal.mk (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (TopologicalSpace.SeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (∀ S : Set (Set (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (FrechetUrysohnSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SequentialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.CountablyTightSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.RadialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SeqCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PerfectlyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(CompletelyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ExtremallyDisconnected (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), @OrderTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) := ⟨fact0, fact1, fact4, fact6, fact10, fact13, fact17, fact19, fact21, fact24, fact27, fact29, fact31, fact32, fact34, fact39, fact43, fact45, fact48, fact49, fact50, fact51, fact52, fact54, fact60, fact63, fact66, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) = (fun i ↦ (16236 : Nat).testBit i.val) :=
  Core.mk_realises 16236 (dec_false fact0) (dec_false fact1) (dec_true fact4) (dec_true fact6) (dec_false fact10) (dec_true fact13) (dec_true fact17) (dec_false fact19) (dec_true fact21) (dec_true fact24) (dec_true fact27) (dec_true fact29) (dec_true fact31) (dec_true fact32) (dec_false fact34) (dec_false fact39) (dec_false fact43) (dec_false fact45) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact54) (dec_false fact60) (dec_false fact63) (dec_false fact66) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16236 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), inferInstance, ⟨fact71, fact73⟩, realises12⟩
-- 0011011011111100000010000000: sum(cantor-set, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact74, fact75, fact3, fact5, fact9, fact12, fact16, fact18, fact20, fact23, fact26, fact28, fact30, fact76, fact33, fact38, fact42, fact44, fact47, fact77, fact78, fact79, fact80, fact81, fact59, fact62, fact65, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  Core.mk_realises 1064812 (dec_false fact74) (dec_false fact75) (dec_true fact3) (dec_true fact5) (dec_false fact9) (dec_true fact12) (dec_true fact16) (dec_false fact18) (dec_true fact20) (dec_true fact23) (dec_true fact26) (dec_true fact28) (dec_true fact30) (dec_true fact76) (dec_false fact33) (dec_false fact38) (dec_false fact42) (dec_false fact44) (dec_false fact47) (dec_false fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact59) (dec_false fact62) (dec_false fact65) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact53, fact72⟩, realises41⟩
-- 0001011000000110000010000000: sum(cantor-set, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(Finite ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (Ultrafilter ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) := ⟨fact85, fact86, fact90, fact97, fact101, fact102, fact104, fact107, fact111, fact114, fact121, fact122, fact123, fact124, fact125, fact126, fact128, fact129, fact131, fact132, fact136, fact137, fact138, fact140, fact144, fact146, fact148, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false fact85) (dec_false fact86) (dec_false fact90) (dec_true fact97) (dec_false fact101) (dec_true fact102) (dec_true fact104) (dec_false fact107) (dec_false fact111) (dec_false fact114) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_true fact125) (dec_false fact126) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact140) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨fact152, fact153⟩, realises52⟩
-- 0011000000001100000110000000: sum(franklin-compact, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(Finite ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  Core.mk_realises 1585164 (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact184, fact185⟩, realises61⟩
-- 0011000000011100000110000000: sum(omega-one-plus-one, product(fort-uncountable, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  Core.mk_realises 1587212 (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact216, fact217⟩, realises67⟩
-- 0000000011111100000110000000: sum(fort-two-to-c, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  Core.mk_realises 1588992 (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_true fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact249, fact250⟩, realises68⟩
-- 0011000011111100000110000000: sum(fort-uncountable, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  Core.mk_realises 1589004 (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact281, fact282⟩, realises69⟩
-- 0011011011111100000110000000: rational-sequence-compactification
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(Finite (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(Countable (OnePoint TopologyByExample.RationalSequence))) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence))) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.RationalSequence))) := ⟨fact287, fact57, fact2, Shared00.fact237, fact8, fact11, fact15, fact7, Shared00.fact223, fact22, fact25, Shared00.fact225, Shared00.fact228, fact295, Shared00.fact222, fact37, fact41, Shared00.fact218, fact46, Shared00.fact227, Shared00.fact241, fact297, fact299, Shared00.fact224, fact58, fact61, fact64, fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow (OnePoint TopologyByExample.RationalSequence) = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  Core.mk_realises 1589100 (dec_false fact287) (dec_false fact57) (dec_true fact2) (dec_true Shared00.fact237) (dec_false fact8) (dec_true fact11) (dec_true fact15) (dec_false fact7) (dec_true Shared00.fact223) (dec_true fact22) (dec_true fact25) (dec_true Shared00.fact225) (dec_true Shared00.fact228) (dec_true fact295) (dec_false Shared00.fact222) (dec_false fact37) (dec_false fact41) (dec_false Shared00.fact218) (dec_false fact46) (dec_true Shared00.fact227) (dec_true Shared00.fact241) (dec_false fact297) (dec_false fact299) (dec_false Shared00.fact224) (dec_false fact58) (dec_false fact61) (dec_false fact64) (dec_false fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.RationalSequence), inferInstance, ⟨Shared00.fact214, Shared00.fact233⟩, realises70⟩
-- 0001000000000010000010100000: stone-cech-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(Finite TopologyByExample.StoneCechRemainder)) ∧ (¬(Countable TopologyByExample.StoneCechRemainder)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechRemainder)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) ∧ (¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechRemainder)) := ⟨Shared03.fact289, Shared03.fact288, Shared03.fact283, Shared03.fact291, Shared03.fact311, Shared03.fact307, Shared03.fact293, Shared03.fact300, Shared03.fact303, Shared03.fact313, Shared03.fact294, Shared03.fact302, Shared03.fact301, Shared03.fact305, Shared03.fact290, Shared03.fact310, Shared03.fact306, Shared03.fact285, Shared03.fact308, Shared03.fact312, Shared03.fact314, Shared03.fact298, Shared03.fact286, Shared03.fact309, Shared03.fact296, Shared03.fact297, Shared03.fact292, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.StoneCechRemainder) = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  Core.mk_realises 5259272 (dec_false Shared03.fact289) (dec_false Shared03.fact288) (dec_false Shared03.fact283) (dec_true Shared03.fact291) (dec_false Shared03.fact311) (dec_false Shared03.fact307) (dec_false Shared03.fact293) (dec_false Shared03.fact300) (dec_false Shared03.fact303) (dec_false Shared03.fact313) (dec_false Shared03.fact294) (dec_false Shared03.fact302) (dec_false Shared03.fact301) (dec_false Shared03.fact305) (dec_true Shared03.fact290) (dec_false Shared03.fact310) (dec_false Shared03.fact306) (dec_false Shared03.fact285) (dec_false Shared03.fact308) (dec_false Shared03.fact312) (dec_true Shared03.fact314) (dec_false Shared03.fact298) (dec_true Shared03.fact286) (dec_false Shared03.fact309) (dec_false Shared03.fact296) (dec_false Shared03.fact297) (dec_false Shared03.fact292) (dec_false fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechRemainder), inferInstance, ⟨Shared03.fact284, Shared03.fact287⟩, realises76⟩
-- 0001011000000010000011100000: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(Finite (Ultrafilter ℕ))) ∧ (¬(Countable (Ultrafilter ℕ))) ∧ (¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.RadialSpace (Ultrafilter ℕ))) ∧ (¬(SeqCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) ∧ (¬(PerfectlyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ))) ∧ (¬(CompletelyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)) ∧ (¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ))) ∧ (¬(PreconnectedSpace (Ultrafilter ℕ))) := ⟨fact118, fact117, fact89, fact96, fact100, fact91, fact103, fact106, fact110, fact113, fact120, fact109, fact108, fact142, fact119, fact99, fact127, fact98, fact130, fact304, fact135, fact115, fact116, fact139, fact143, fact145, fact147, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  Core.mk_realises 7356520 (dec_false fact118) (dec_false fact117) (dec_false fact89) (dec_true fact96) (dec_false fact100) (dec_true fact91) (dec_true fact103) (dec_false fact106) (dec_false fact110) (dec_false fact113) (dec_false fact120) (dec_false fact109) (dec_false fact108) (dec_false fact142) (dec_true fact119) (dec_false fact99) (dec_false fact127) (dec_false fact98) (dec_false fact130) (dec_false fact304) (dec_true fact135) (dec_true fact115) (dec_true fact116) (dec_false fact139) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  ⟨(Ultrafilter ℕ), inferInstance, ⟨fact93, fact92⟩, realises80⟩
-- 1111111111111001111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (Finite Unit) ∧ (Countable Unit) ∧ (Cardinal.mk Unit ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.SeparableSpace Unit) ∧ (∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Unit) ∧ (FrechetUrysohnSpace Unit) ∧ (SequentialSpace Unit) ∧ (TopologyByExample.CountablyTightSpace Unit) ∧ (TopologyByExample.RadialSpace Unit) ∧ (SeqCompactSpace Unit) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Unit)) ∧ (¬(TopologyByExample.ContainsBetaNat Unit)) ∧ (PerfectlyNormalSpace Unit) ∧ (TopologyByExample.HereditarilyParacompactSpace Unit) ∧ (CompletelyNormalSpace Unit) ∧ (TopologyByExample.HereditarilySeparableSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (ExtremallyDisconnected Unit) ∧ (TopologyByExample.FSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Unit) ∧ (TopologyByExample.EberleinCompactSpace Unit) ∧ (TopologyByExample.CorsonCompactSpace Unit) ∧ (PreconnectedSpace Unit) := ⟨fact308, fact309, fact314, fact315, fact317, fact318, fact319, fact320, fact321, fact323, fact325, fact327, fact329, fact330, fact333, fact334, fact335, fact336, fact324, fact337, fact338, fact339, fact340, fact326, fact341, fact342, fact343, fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow (Unit) = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  Core.mk_realises 268410879 (dec_true fact308) (dec_true fact309) (dec_true fact314) (dec_true fact315) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320) (dec_true fact321) (dec_true fact323) (dec_true fact325) (dec_true fact327) (dec_true fact329) (dec_false fact330) (dec_false fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336) (dec_true fact324) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_true fact326) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_true fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨fact346, fact332⟩, realises178⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
