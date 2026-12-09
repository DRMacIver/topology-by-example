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
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
private theorem fact0 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact1 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact2 : ¬(Finite TopologyByExample.BucketHandle.Space) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact3 : ¬(Finite (sp6)) :=
  have _h6 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h7 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic98 _ _ _ fact2 («conditional_rule.product-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact4 : ¬(Countable (sp6)) :=
  have _h10 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h11 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic98 _ _ _ fact1 («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact5 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact6 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact7 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact8 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact9 : FirstCountableTopology TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact10 : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum :=
  propLogic19 _ _ _ _ fact5 fact7 fact9 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact11 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic20 _ _ _ fact10 Shared01.fact1 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2))
private theorem fact12 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact13 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic20 _ _ _ fact12 Shared01.fact36 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact14 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h26 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h27 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic96 _ _ _ Shared01.fact18 («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact15 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact16 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic20 _ _ _ fact15 Shared01.fact30 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact17 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)))
private theorem fact18 : ¬(FirstCountableTopology (sp6)) :=
  have _h36 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic43 _ _ Shared01.fact26 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact19 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h40 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h41 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic97 _ _ _ Shared01.fact3 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact20 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact21 : ¬(SequentialSpace (sp6)) :=
  have _h45 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h46 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic97 _ _ _ Shared01.fact31 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact22 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h49 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h50 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic97 _ _ _ Shared01.fact12 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact23 : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact24 : SequentialSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact25 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact26 : SeqCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic22 _ _ _ fact24 fact25 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact27 : SeqCompactSpace (sp6) :=
  propLogic20 _ _ _ fact26 Shared01.fact32 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact28 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact29 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact30 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact31 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space :=
  propLogic32 _ _ _ fact28 fact30 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)) (h2 := h2))
private theorem fact32 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h69 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h70 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic106 _ _ _ fact31 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact33 : T2Space (sp6) :=
  propLogic20 _ _ _ fact7 Shared01.fact34 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact34 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic2 _ _ _ fact33 fact27 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact35 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h77 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic43 _ _ Shared01.fact17 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact36 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h80 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h81 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic97 _ _ _ Shared01.fact28 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact37 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact38 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact39 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic159 _ _ _ _ _ _ _ _ _ Shared01.fact17 fact28 fact9 fact38 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact40 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h88 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h89 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic97 _ _ _ Shared01.fact29 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact41 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic51 _ _ _ fact8 fact1 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact42 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h94 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h95 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic98 _ _ _ fact41 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact43 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact44 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
private theorem fact45 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact46 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic11 _ _ _ fact43 fact45 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h102 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h103 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic98 _ _ _ fact46 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact48 : ¬(PreirreducibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact49 : ¬(ExtremallyDisconnected TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ _ fact43 fact48 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact50 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h110 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic43 _ _ fact49 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact51 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact52 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact53 : CompletelyRegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic20 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact54 : ∀ S : Set (Set TopologyByExample.BucketHandle.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact55 : ¬(TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) :=
  propLogic145 _ _ _ _ fact53 fact54 fact49 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (h3 := h3))
private theorem fact56 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h123 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h124 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic107 _ _ _ fact55 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h128 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h127 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic5 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact43 fact37 h128
  exact h127
private theorem fact58 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h129 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h130 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic108 _ _ _ _ _ fact5 fact57 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact59 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h133 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h134 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic96 _ _ _ Shared01.fact15 («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact60 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h137 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h138 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic96 _ _ _ Shared01.fact19 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact61 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h141 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h142 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic96 _ _ _ Shared01.fact5 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact62 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic40 _ _ Shared01.fact21 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact63 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic31 _ _ _ Shared01.fact14 fact62 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact64 : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic79 _ _ Shared01.fact24 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact65 : ¬(PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic24 _ _ _ fact63 fact64 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact66 : ¬(PreconnectedSpace (sp6)) :=
  have _h153 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h154 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic96 _ _ _ fact65 («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact67 : CompactSpace (sp6) :=
  propLogic20 _ _ _ fact5 Shared01.fact2 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact68 : ¬(Finite (sp7)) :=
  have _h159 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h160 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic98 _ _ _ fact2 («conditional_rule.product-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact69 : ¬(Countable (sp7)) :=
  have _h163 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h164 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic98 _ _ _ fact1 («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact70 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic20 _ _ _ fact10 Shared02.fact318 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact71 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic20 _ _ _ fact12 Shared02.fact338 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact72 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h171 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h172 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact127 («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact73 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic20 _ _ _ fact15 Shared01.fact135 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact74 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp7)))
private theorem fact75 : ¬(FirstCountableTopology (sp7)) :=
  have _h179 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic43 _ _ Shared02.fact329 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact76 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  have _h183 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h184 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic97 _ _ _ Shared02.fact331 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact77 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact78 : SequentialSpace (sp7) :=
  propLogic99 _ _ _ _ _ _ _ _ _ fact5 fact7 fact9 Shared02.fact325 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact79 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact80 : TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact81 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic101 _ _ _ _ _ _ _ fact5 fact7 fact80 Shared02.fact326 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact82 : SeqCompactSpace (sp7) :=
  propLogic20 _ _ _ fact26 Shared02.fact335 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact83 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h198 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h199 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic106 _ _ _ fact31 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact84 : T2Space (sp7) :=
  propLogic20 _ _ _ fact7 Shared02.fact324 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact85 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic2 _ _ _ fact84 fact82 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7)))
private theorem fact86 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h206 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic43 _ _ Shared01.fact149 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact87 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  have _h209 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h210 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic97 _ _ _ Shared01.fact146 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact88 : ¬(CompletelyNormalSpace (sp7)) :=
  have _h213 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic43 _ _ Shared01.fact121 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact89 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h216 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h217 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic97 _ _ _ Shared01.fact133 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact90 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h220 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h221 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic98 _ _ _ fact41 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h224 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h225 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic98 _ _ _ fact46 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact92 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h228 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic43 _ _ fact49 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact93 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h231 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h232 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic107 _ _ _ fact55 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact94 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h235 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h236 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic108 _ _ _ _ _ fact5 fact57 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact95 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h239 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h240 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact126 («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact96 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  have _h243 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h244 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact139 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact97 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  have _h247 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h248 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact132 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact98 : ¬(PreconnectedSpace (sp7)) :=
  have _h251 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h252 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic96 _ _ _ Shared01.fact129 («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact99 : CompactSpace (sp7) :=
  propLogic20 _ _ _ fact5 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact100 : ¬(Finite (sp3)) :=
  propLogic98 _ _ _ Shared03.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact101 : ¬(Countable (sp3)) :=
  propLogic98 _ _ _ Shared03.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact102 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared03.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact103 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic96 _ _ _ Shared00.fact263 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact104 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact105 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic96 _ _ _ Shared00.fact259 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact106 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared00.fact253 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact107 : ¬(FirstCountableTopology (sp3)) :=
  propLogic98 _ _ _ Shared03.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact108 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact109 : ¬(SequentialSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact110 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact111 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact64 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact112 : ¬(SeqCompactSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact47 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact113 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp3)) :=
  propLogic103 _ _ _ Shared03.fact54 Shared00.fact258 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact114 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic106 _ _ _ Shared03.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact115 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact116 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact61 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact117 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact118 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact119 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact65 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact120 : ZeroDimensionalSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact67 Shared00.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact121 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic98 _ _ _ Shared03.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact122 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact52 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact123 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact40 Shared00.fact252 Shared03.fact63 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact124 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact125 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact126 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic98 _ _ _ Shared03.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact127 : ¬(PreconnectedSpace (sp3)) :=
  have _h311 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h312 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact128 : CompactSpace (sp3) :=
  propLogic100 _ _ _ Shared03.fact40 Shared00.fact252 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact129 : T2Space (sp3) :=
  propLogic100 _ _ _ Shared03.fact42 Shared00.fact256 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact130 : ¬(Finite (sp5)) :=
  propLogic98 _ _ _ Shared03.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact131 : ¬(Countable (sp5)) :=
  propLogic98 _ _ _ Shared03.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact132 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared03.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact133 : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic0 _ _ Shared03.fact67 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact134 : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact135 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic22 _ _ _ Shared03.fact43 fact134 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact136 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic100 _ _ _ fact135 Shared02.fact244 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact138 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic96 _ _ _ Shared02.fact259 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact139 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared02.fact246 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact140 : ¬(FirstCountableTopology (sp5)) :=
  propLogic98 _ _ _ Shared03.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact141 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact142 : ¬(SequentialSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact143 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact144 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact64 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact145 : ¬(SeqCompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact47 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact146 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp5)) :=
  propLogic103 _ _ _ Shared03.fact54 Shared02.fact257 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact147 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic106 _ _ _ Shared03.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact148 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact149 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact61 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact150 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact151 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact152 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact65 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact153 : ZeroDimensionalSpace (sp5) :=
  propLogic100 _ _ _ Shared03.fact67 Shared02.fact266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact154 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic98 _ _ _ Shared03.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact155 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact52 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact156 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact40 Shared02.fact237 Shared03.fact63 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact157 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact158 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact159 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared03.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact160 : ¬(PreconnectedSpace (sp5)) :=
  have _h379 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h380 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact161 : CompactSpace (sp5) :=
  propLogic100 _ _ _ Shared03.fact40 Shared02.fact237 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact162 : T2Space (sp5) :=
  propLogic100 _ _ _ Shared03.fact42 Shared02.fact240 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact163 : ¬(Finite (sp0)) :=
  propLogic89 _ _ _ Shared03.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact164 : ¬(Countable (sp0)) :=
  propLogic89 _ _ _ Shared03.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact165 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared03.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact166 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic119 _ _ _ Shared01.fact205 fact135 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact167 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact168 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic67 _ _ _ Shared01.fact206 («conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact169 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic119 _ _ _ Shared01.fact203 Shared03.fact44 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact170 : ¬(FirstCountableTopology (sp0)) :=
  propLogic89 _ _ _ Shared03.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact171 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact172 : ¬(SequentialSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact173 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact174 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact64 («conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact175 : ¬(SeqCompactSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact47 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact176 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic121 _ _ _ Shared01.fact211 Shared03.fact54 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact177 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic142 _ _ _ Shared03.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact178 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact179 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact61 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact180 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact181 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact182 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact65 («conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact183 : ZeroDimensionalSpace (sp0) :=
  propLogic119 _ _ _ Shared01.fact221 Shared03.fact67 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact184 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic89 _ _ _ Shared03.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact185 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact52 («conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact186 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared01.fact193 Shared03.fact40 Shared03.fact63 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact187 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact188 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact189 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact190 : ¬(PreconnectedSpace (sp0)) :=
  have _h441 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  have _h442 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact191 : CompactSpace (sp0) :=
  propLogic119 _ _ _ Shared01.fact193 Shared03.fact40 («conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact192 : T2Space (sp0) :=
  propLogic119 _ _ _ Shared01.fact194 Shared03.fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact193 : ¬(IndiscreteTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic4 _ _ Shared03.fact47 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact194 : ¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic24 _ _ _ Shared03.fact67 fact193 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact195 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
private theorem fact196 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic34 _ _ fact195 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact197 : ¬(Finite (sp1)) :=
  propLogic98 _ _ _ fact196 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact198 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
private theorem fact199 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
private theorem fact200 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
private theorem fact201 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic70 _ _ _ fact199 fact200 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact202 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 _ _ _ fact198 fact201 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact203 : ¬(Countable (sp1)) :=
  propLogic98 _ _ _ fact202 («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact204 : ¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) :=
  propLogic39 _ _ fact199 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact205 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ fact204 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact206 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.weightAtMostContinuum
private theorem fact207 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic100 _ _ _ fact206 Shared01.fact205 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact208 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic39 _ _ fact199 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact209 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact210 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact211 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic98 _ _ _ fact210 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact212 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic96 _ _ _ Shared01.fact206 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact213 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
private theorem fact214 : ∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact215 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ fact214 Shared01.fact203 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact216 : ¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic29 _ _ _ _ fact198 fact200 fact204 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact217 : ¬(FirstCountableTopology (sp1)) :=
  propLogic98 _ _ _ fact216 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact218 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic82 _ _ _ _ _ fact198 fact200 fact214 fact204 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (h4 := h4))
private theorem fact219 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic98 _ _ _ fact218 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact220 : CountablyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact221 : ¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic5 _ _ _ fact220 fact201 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact222 : ¬(SequentialSpace (sp1)) :=
  propLogic98 _ _ _ fact221 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact223 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic52 _ _ fact199 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact224 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic98 _ _ _ fact223 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact225 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic53 _ _ _ _ fact198 fact200 fact201 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact226 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic98 _ _ _ fact225 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact227 : ¬(SeqCompactSpace (sp1)) :=
  propLogic98 _ _ _ fact201 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact228 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic106 _ _ _ fact195 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact229 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic106 _ _ _ fact199 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact230 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic98 _ _ _ fact209 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact231 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic8 _ _ _ fact200 fact208 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact232 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic98 _ _ _ fact231 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact233 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic98 _ _ _ fact208 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact234 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact235 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic98 _ _ _ fact234 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact236 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic15 _ _ _ _ fact198 fact200 fact201 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact237 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic98 _ _ _ fact236 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact238 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
private theorem fact239 : ZeroDimensionalSpace (sp1) :=
  propLogic100 _ _ _ fact238 Shared01.fact221 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact240 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic13 _ _ fact195 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact241 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic24 _ _ _ fact200 fact240 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact242 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic98 _ _ _ fact241 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact243 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact244 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic28 _ _ _ _ fact243 fact200 fact195 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact245 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic98 _ _ _ fact244 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := by
  have h542 : (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CantorCubeContinuum.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
  have h541 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) fact208 h542
  exact h541
private theorem fact247 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ fact198 Shared01.fact193 fact246 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact248 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic96 _ _ _ Shared01.fact207 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact249 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic8 _ _ _ fact206 fact204 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact250 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact251 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic98 _ _ _ fact250 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact252 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic98 _ _ _ fact249 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact253 : ¬(PreconnectedSpace (sp1)) :=
  have _h555 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  have _h556 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact254 : CompactSpace (sp1) :=
  propLogic100 _ _ _ fact198 Shared01.fact193 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact255 : T2Space (sp1) :=
  propLogic100 _ _ _ fact200 Shared01.fact194 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact256 : ¬(Finite (sp2)) :=
  propLogic98 _ _ _ Shared02.fact38 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact257 : ¬(Countable (sp2)) :=
  propLogic98 _ _ _ Shared02.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact258 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared02.fact40 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact259 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic96 _ _ _ Shared00.fact263 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact260 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact51 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact261 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact47 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact262 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared02.fact36 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact263 : ¬(FirstCountableTopology (sp2)) :=
  propLogic98 _ _ _ Shared02.fact56 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact264 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact60 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact265 : ¬(SequentialSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact74 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact266 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact267 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact71 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact268 : ¬(SeqCompactSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact70 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact269 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp2)) :=
  propLogic103 _ _ _ Shared02.fact58 Shared00.fact258 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact270 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic106 _ _ _ Shared02.fact39 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact271 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact69 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact272 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact62 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact273 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact274 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact63 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact275 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact73 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact276 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact72 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact277 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic98 _ _ _ Shared02.fact55 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact278 : TopologyByExample.FSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact33 Shared00.fact255 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact279 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared02.fact34 Shared00.fact252 Shared02.fact67 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact280 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact37 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact281 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact53 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact282 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact283 : ¬(PreconnectedSpace (sp2)) :=
  have _h617 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  have _h618 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact284 : CompactSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact34 Shared00.fact252 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact285 : T2Space (sp2) :=
  propLogic100 _ _ _ Shared02.fact35 Shared00.fact256 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact286 : ¬(Finite (sp8)) :=
  propLogic67 _ _ _ Shared02.fact38 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact287 : ¬(Countable (sp8)) :=
  propLogic67 _ _ _ Shared02.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact288 : ¬(Cardinal.mk (sp8) ≤ Cardinal.continuum) :=
  propLogic67 _ _ _ Shared02.fact40 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact289 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic119 _ _ _ Shared02.fact45 Shared02.fact130 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact290 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact51 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact291 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact47 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact292 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic67 _ _ _ Shared02.fact36 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact293 : ¬(FirstCountableTopology (sp8)) :=
  propLogic67 _ _ _ Shared02.fact56 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact294 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact60 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact295 : ¬(SequentialSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact74 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact296 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact297 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact71 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact298 : ¬(SeqCompactSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact70 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact299 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp8)) :=
  propLogic121 _ _ _ Shared02.fact58 Shared02.fact177 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact300 : TopologyByExample.ContainsBetaNat (sp8) :=
  propLogic120 _ _ _ Shared02.fact39 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact301 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact69 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact302 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact62 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact303 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact304 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact63 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact305 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact73 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact306 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact72 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact307 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic67 _ _ _ Shared02.fact55 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact308 : TopologyByExample.FSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact33 Shared02.fact176 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact309 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared02.fact34 Shared03.fact210 Shared02.fact67 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact310 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact37 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact53 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact312 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic67 _ _ _ Shared02.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact313 : ¬(PreconnectedSpace (sp8)) :=
  have _h679 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  have h681 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h681
  have _h680 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h681
    exact (inferInstance))
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact314 : CompactSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact34 Shared03.fact210 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact315 : T2Space (sp8) :=
  propLogic119 _ _ _ Shared02.fact35 Shared03.fact218 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact316 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.dyadicSpace
private theorem fact317 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
private theorem fact318 : ¬(Finite (sp4)) :=
  propLogic98 _ _ _ fact2 («conditional_rule.sum-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact319 : ¬(Countable (sp4)) :=
  propLogic98 _ _ _ fact1 («conditional_rule.sum-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact320 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ fact10 Shared03.fact283 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact321 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic100 _ _ _ fact12 Shared03.fact318 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact322 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact313 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact323 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact296 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact324 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared03.fact295 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact325 : ¬(FirstCountableTopology (sp4)) :=
  propLogic96 _ _ _ Shared03.fact290 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact326 : FrechetUrysohnSpace (sp4) :=
  propLogic100 _ _ _ fact23 Shared03.fact298 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact327 : SequentialSpace (sp4) :=
  propLogic100 _ _ _ fact24 Shared03.fact299 («conditional_rule.sum-sequential» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact328 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic100 _ _ _ fact80 Shared03.fact300 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact329 : TopologyByExample.RadialSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact330 : TopologyByExample.RadialSpace (sp4) :=
  propLogic100 _ _ _ fact329 Shared03.fact316 («conditional_rule.sum-radial» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact331 : SeqCompactSpace (sp4) :=
  propLogic100 _ _ _ fact26 Shared03.fact317 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact332 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic106 _ _ _ fact31 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact333 : PerfectlyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact334 : CompletelyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact335 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.BucketHandle.Space) :=
  propLogic13 _ _ fact334 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact336 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic103 _ _ _ fact335 Shared03.fact294 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact337 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact315 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact338 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact339 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic100 _ _ _ fact338 Shared03.fact286 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact340 : CompletelyNormalSpace (sp4) :=
  propLogic100 _ _ _ fact334 Shared03.fact288 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact341 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact312 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact342 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic98 _ _ _ fact41 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact343 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic98 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact344 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic98 _ _ _ fact49 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact345 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic98 _ _ _ fact55 («conditional_rule.sum-f-space» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact346 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ fact5 Shared03.fact285 fact57 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact347 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact304 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact348 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact305 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact349 : TopologyByExample.EberleinCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic38 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact350 : TopologyByExample.CorsonCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact351 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic100 _ _ _ fact350 Shared03.fact284 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact352 : ¬(PreconnectedSpace (sp4)) :=
  have _h756 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h757 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact353 : CompactSpace (sp4) :=
  propLogic100 _ _ _ fact5 Shared03.fact285 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact354 : T2Space (sp4) :=
  propLogic100 _ _ _ fact7 Shared03.fact287 («conditional_rule.sum-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
-- 0011011000001100000000000000: product(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact3, fact4, fact11, fact13, fact14, fact16, fact17, fact18, fact20, fact21, fact22, fact19, fact27, fact32, fact34, fact35, fact36, fact39, fact40, fact42, fact47, fact50, fact56, fact58, fact59, fact60, fact61, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (12396 : Nat).testBit i.val) :=
  Core.mk_realises 12396 (dec_false fact3) (dec_false fact4) (dec_true fact11) (dec_true fact13) (dec_false fact14) (dec_true fact16) (dec_true fact17) (dec_false fact18) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact19) (dec_true fact27) (dec_true fact32) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact39) (dec_false fact40) (dec_false fact42) (dec_false fact47) (dec_false fact50) (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact67, fact33⟩, realises3⟩
-- 0011011001101100000000000000: product(bucket-handle, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact77, fact78, fact81, fact76, fact82, fact83, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13932 : Nat).testBit i.val) :=
  Core.mk_realises 13932 (dec_false fact68) (dec_false fact69) (dec_true fact70) (dec_true fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_false fact77) (dec_true fact78) (dec_true fact81) (dec_false fact76) (dec_true fact82) (dec_true fact83) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13932 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact99, fact84⟩, realises6⟩
-- 0000000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  Core.mk_realises 1064960 (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact128, fact129⟩, realises43⟩
-- 0001000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact130, fact131, fact132, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  Core.mk_realises 1064968 (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact161, fact162⟩, realises44⟩
-- 0001001000000010000010000000: sum(measure-algebra-stone-space, beta-nat-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) := ⟨fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  Core.mk_realises 1065032 (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), inferInstance, ⟨fact191, fact192⟩, realises46⟩
-- 0001011000000010000010000000: beta-nat-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space)) := ⟨Shared03.fact53, Shared03.fact48, Shared03.fact39, fact135, Shared03.fact57, Shared03.fact43, Shared03.fact44, Shared03.fact60, Shared03.fact45, Shared03.fact66, Shared03.fact49, Shared03.fact64, Shared03.fact47, Shared03.fact54, Shared03.fact38, Shared03.fact56, Shared03.fact61, Shared03.fact41, Shared03.fact62, Shared03.fact65, Shared03.fact67, Shared03.fact59, Shared03.fact52, Shared03.fact63, Shared03.fact55, Shared03.fact58, Shared03.fact46, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (TopologyByExample.BetaNatIdentifiedPair.Space) = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  Core.mk_realises 1065064 (dec_false Shared03.fact53) (dec_false Shared03.fact48) (dec_false Shared03.fact39) (dec_true fact135) (dec_false Shared03.fact57) (dec_true Shared03.fact43) (dec_true Shared03.fact44) (dec_false Shared03.fact60) (dec_false Shared03.fact45) (dec_false Shared03.fact66) (dec_false Shared03.fact49) (dec_false Shared03.fact64) (dec_false Shared03.fact47) (dec_false Shared03.fact54) (dec_true Shared03.fact38) (dec_false Shared03.fact56) (dec_false Shared03.fact61) (dec_false Shared03.fact41) (dec_false Shared03.fact62) (dec_false Shared03.fact65) (dec_true Shared03.fact67) (dec_false Shared03.fact59) (dec_false Shared03.fact52) (dec_false Shared03.fact63) (dec_false Shared03.fact55) (dec_false Shared03.fact58) (dec_false Shared03.fact46) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaNatIdentifiedPair.Space), inferInstance, ⟨Shared03.fact40, Shared03.fact42⟩, realises47⟩
-- 0001001000000110000010000000: sum(cantor-cube-continuum, measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) := ⟨fact197, fact203, fact205, fact207, fact211, fact212, fact215, fact217, fact219, fact222, fact224, fact226, fact227, fact228, fact229, fact230, fact232, fact233, fact235, fact237, fact239, fact242, fact245, fact247, fact248, fact251, fact252, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  Core.mk_realises 1073224 (dec_false fact197) (dec_false fact203) (dec_false fact205) (dec_true fact207) (dec_false fact211) (dec_false fact212) (dec_true fact215) (dec_false fact217) (dec_false fact219) (dec_false fact222) (dec_false fact224) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229) (dec_false fact230) (dec_false fact232) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_true fact239) (dec_false fact242) (dec_false fact245) (dec_false fact247) (dec_false fact248) (dec_false fact251) (dec_false fact252) (dec_false fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact254, fact255⟩, realises51⟩
-- 0000000000000010000000100000: sum(beta-half-line-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  Core.mk_realises 4210688 (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact284, fact285⟩, realises73⟩
-- 0001000000000010000000100000: sum(beta-half-line-remainder, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) := ⟨fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  Core.mk_realises 4210696 (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), inferInstance, ⟨fact314, fact315⟩, realises74⟩
-- 0001011000000110000010001000: cantor-cube-continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(Finite TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space)) := ⟨fact196, fact202, fact204, fact206, fact210, fact213, fact214, fact216, fact218, fact221, fact223, fact225, fact201, fact195, fact199, fact209, fact231, fact208, fact234, fact236, fact238, fact241, fact244, fact246, fact316, fact250, fact249, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow (TopologyByExample.CantorCubeContinuum.Space) = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  Core.mk_realises 17850472 (dec_false fact196) (dec_false fact202) (dec_false fact204) (dec_true fact206) (dec_false fact210) (dec_true fact213) (dec_true fact214) (dec_false fact216) (dec_false fact218) (dec_false fact221) (dec_false fact223) (dec_false fact225) (dec_false fact201) (dec_true fact195) (dec_true fact199) (dec_false fact209) (dec_false fact231) (dec_false fact208) (dec_false fact234) (dec_false fact236) (dec_true fact238) (dec_false fact241) (dec_false fact244) (dec_false fact246) (dec_true fact316) (dec_false fact250) (dec_false fact249) (dec_false fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeContinuum.Space), inferInstance, ⟨fact198, fact200⟩, realises96⟩
-- 0011000011111100110000000010: sum(bucket-handle, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(Finite ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact330, fact331, fact332, fact336, fact337, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact351, fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  Core.mk_realises 67321612 (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_true fact327) (dec_true fact328) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_false fact336) (dec_false fact337) (dec_true fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact351) (dec_false fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact353, fact354⟩, realises101⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
