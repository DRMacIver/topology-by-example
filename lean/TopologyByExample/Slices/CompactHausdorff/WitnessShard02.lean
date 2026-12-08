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
private theorem fact0 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact1 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact2 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact3 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact4 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h7 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h6 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic22 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact3 fact4 h7
  exact h6
private theorem fact6 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic26 _ _ _ _ fact0 fact2 fact5 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact7 : ¬(Finite TopologyByExample.BucketHandle.Space) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact8 : ¬(Finite (sp6)) :=
  have _h10 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h11 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic63 _ _ _ fact7 («conditional_rule.product-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact9 : ¬(Countable (sp6)) :=
  have _h14 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h15 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic63 _ _ _ fact6 («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact10 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact11 : FirstCountableTopology TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact12 : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum :=
  propLogic17 _ _ _ _ fact0 fact2 fact11 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact13 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic136 _ _ Shared03.fact186 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact14 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic18 _ _ _ fact12 fact13 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2))
private theorem fact15 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact16 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic137 _ _ _ _ Shared03.fact200 Shared03.fact198 Shared03.fact201 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact17 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic18 _ _ _ fact15 fact16 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic69 _ _ Shared03.fact196 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact19 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact20 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h36 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h37 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact19 («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact21 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact22 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic136 _ _ Shared03.fact190 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact23 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic18 _ _ _ fact21 fact22 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact24 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)))
private theorem fact25 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic93 _ _ _ Shared03.fact199 Shared03.fact194 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact26 : ¬(FirstCountableTopology (sp6)) :=
  have _h50 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ fact25 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact27 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
private theorem fact28 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h54 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h55 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact27 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact29 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic12 _ _ fact28 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact30 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
private theorem fact31 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact32 : ¬(SequentialSpace (sp6)) :=
  have _h61 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h62 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact31 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact33 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h65 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h66 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact30 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact34 : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact35 : SequentialSpace TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact36 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact37 : SeqCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic15 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact38 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic1 _ _ Shared03.fact192 (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact39 : SeqCompactSpace (sp6) :=
  propLogic18 _ _ _ fact37 fact38 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact40 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact42 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) :=
  propLogic12 _ _ fact41 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact43 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space :=
  propLogic24 _ _ _ fact40 fact42 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)) (h2 := h2))
private theorem fact44 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h87 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h88 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic72 _ _ _ fact43 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact45 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic92 _ _ _ Shared03.fact198 Shared03.fact200 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact46 : T2Space (sp6) :=
  propLogic18 _ _ _ fact2 fact45 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact47 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic41 _ _ _ fact46 fact39 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact48 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h97 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ fact18 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact49 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic69 _ _ Shared03.fact195 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact50 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h102 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h103 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact49 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact51 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic12 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact52 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic138 _ _ _ _ _ _ _ _ _ fact18 fact40 fact11 fact51 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact53 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact54 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h112 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h113 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic62 _ _ _ fact53 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact55 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic12 _ _ fact41 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact56 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic21 _ _ _ fact40 fact55 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact57 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h120 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h121 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic63 _ _ _ fact56 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact58 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
private theorem fact59 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic12 _ _ fact58 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact60 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic16 _ _ _ fact3 fact59 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact61 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h128 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h129 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic63 _ _ _ fact60 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact62 : ¬(PreirreducibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic12 _ _ fact4 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact63 : ¬(ExtremallyDisconnected TopologyByExample.BucketHandle.Space) :=
  propLogic22 _ _ _ fact3 fact62 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact64 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h136 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic69 _ _ fact63 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact65 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact66 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact67 : CompletelyRegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic18 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact68 : ∀ S : Set (Set TopologyByExample.BucketHandle.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact69 : ¬(TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) :=
  propLogic122 _ _ _ _ fact67 fact68 fact63 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (h3 := h3))
private theorem fact70 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h149 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h150 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic73 _ _ _ fact69 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact71 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h153 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h154 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic74 _ _ _ _ _ fact0 fact5 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact72 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic136 _ _ Shared03.fact197 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact73 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic139 _ _ Shared03.fact189 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact74 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic4 _ _ _ fact72 fact73 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact75 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h163 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h164 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact74 («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact76 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic136 _ _ Shared03.fact191 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact77 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic22 _ _ _ fact76 fact19 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2))
private theorem fact78 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h171 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h172 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact77 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact79 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 _ _ fact27 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact80 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 _ _ fact79 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact81 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h179 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h180 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact80 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact82 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic136 _ _ Shared03.fact199 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact83 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic36 _ _ _ fact72 fact82 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact84 : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic77 _ _ Shared03.fact187 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact85 : ¬(PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic8 _ _ _ fact83 fact84 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact86 : ¬(PreconnectedSpace (sp6)) :=
  have _h191 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h192 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic61 _ _ _ fact85 («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact87 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic91 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact88 : CompactSpace (sp6) :=
  propLogic18 _ _ _ fact0 fact87 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact89 : ¬(Finite (sp7)) :=
  have _h199 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h200 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ fact7 («conditional_rule.product-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact90 : ¬(Countable (sp7)) :=
  have _h203 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h204 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ fact6 («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact91 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic18 _ _ _ fact12 Shared01.fact120 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact92 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic18 _ _ _ fact15 Shared01.fact152 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact93 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h211 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h212 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared01.fact128 («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact94 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic18 _ _ _ fact21 Shared01.fact136 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact95 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp7)))
private theorem fact96 : ¬(FirstCountableTopology (sp7)) :=
  have _h219 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ Shared01.fact144 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact97 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  have _h223 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h224 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact151 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact98 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic12 _ _ fact97 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact99 : SequentialSpace (sp7) :=
  propLogic64 _ _ _ _ _ _ _ _ _ fact0 fact2 fact11 Shared01.fact138 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact100 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact101 : TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact102 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic66 _ _ _ _ _ _ _ fact0 fact2 fact101 Shared01.fact139 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact103 : SeqCompactSpace (sp7) :=
  propLogic18 _ _ _ fact37 Shared01.fact145 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact104 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h238 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h239 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic72 _ _ _ fact43 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact105 : T2Space (sp7) :=
  propLogic18 _ _ _ fact2 Shared01.fact124 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact106 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic41 _ _ _ fact105 fact103 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7)))
private theorem fact107 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h246 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ Shared01.fact150 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact108 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  have _h249 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h250 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact147 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact109 : ¬(CompletelyNormalSpace (sp7)) :=
  have _h253 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic69 _ _ Shared01.fact122 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact110 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h256 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h257 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact134 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact111 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h260 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h261 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ fact56 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact112 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h264 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h265 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ fact60 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact113 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h268 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic69 _ _ fact63 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact114 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h271 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h272 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic73 _ _ _ fact69 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact115 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h275 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h276 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic74 _ _ _ _ _ fact0 fact5 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact116 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h279 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h280 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared01.fact127 («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact117 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  have _h283 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h284 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared01.fact140 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact118 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  have _h287 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h288 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared01.fact133 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact119 : ¬(PreconnectedSpace (sp7)) :=
  have _h291 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h292 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared01.fact130 («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact120 : CompactSpace (sp7) :=
  propLogic18 _ _ _ fact0 Shared01.fact121 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact121 : ¬(Finite (sp3)) :=
  propLogic63 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact122 : ¬(Countable (sp3)) :=
  propLogic63 _ _ _ Shared02.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact123 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared02.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact124 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic61 _ _ _ Shared03.fact213 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact125 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact126 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact209 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact127 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ Shared03.fact203 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact128 : ¬(FirstCountableTopology (sp3)) :=
  propLogic63 _ _ _ Shared02.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact129 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact130 : ¬(SequentialSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact131 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact132 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact64 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact133 : ¬(SeqCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact47 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact134 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp3)) :=
  propLogic68 _ _ _ Shared02.fact54 Shared03.fact208 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact135 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic72 _ _ _ Shared02.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact136 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact137 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact61 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact138 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact139 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact140 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact65 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact141 : ZeroDimensionalSpace (sp3) :=
  propLogic65 _ _ _ Shared02.fact67 Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact142 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic63 _ _ _ Shared02.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact143 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact52 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact144 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared02.fact40 Shared03.fact202 Shared02.fact63 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact145 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact146 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact147 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared02.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact148 : ¬(PreconnectedSpace (sp3)) :=
  have _h351 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h352 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact149 : CompactSpace (sp3) :=
  propLogic65 _ _ _ Shared02.fact40 Shared03.fact202 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact150 : T2Space (sp3) :=
  propLogic65 _ _ _ Shared02.fact42 Shared03.fact206 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact151 : ¬(Finite (sp5)) :=
  propLogic63 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact152 : ¬(Countable (sp5)) :=
  propLogic63 _ _ _ Shared02.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact153 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared02.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact154 : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic1 _ _ Shared02.fact67 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact155 : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact156 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic15 _ _ _ Shared02.fact43 fact155 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact157 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic65 _ _ _ fact156 Shared01.fact192 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact158 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact159 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic61 _ _ _ Shared01.fact207 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact160 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ Shared01.fact194 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact161 : ¬(FirstCountableTopology (sp5)) :=
  propLogic63 _ _ _ Shared02.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact162 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact163 : ¬(SequentialSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact164 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact165 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact64 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact166 : ¬(SeqCompactSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact47 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact167 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp5)) :=
  propLogic68 _ _ _ Shared02.fact54 Shared01.fact205 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact168 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic72 _ _ _ Shared02.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact169 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact170 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact61 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact171 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact172 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact173 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact65 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact174 : ZeroDimensionalSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact67 Shared01.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact175 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic63 _ _ _ Shared02.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact176 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact52 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact177 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared02.fact40 Shared01.fact185 Shared02.fact63 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact178 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact179 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact180 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact181 : ¬(PreconnectedSpace (sp5)) :=
  have _h419 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h420 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact182 : CompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact40 Shared01.fact185 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact183 : T2Space (sp5) :=
  propLogic65 _ _ _ Shared02.fact42 Shared01.fact188 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact184 : ¬(Finite (sp0)) :=
  propLogic94 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact185 : ¬(Countable (sp0)) :=
  propLogic94 _ _ _ Shared02.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact186 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic94 _ _ _ Shared02.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact187 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic90 _ _ _ Shared00.fact195 fact156 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact189 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic89 _ _ _ Shared00.fact196 («conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact190 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic90 _ _ _ Shared00.fact193 Shared02.fact44 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact191 : ¬(FirstCountableTopology (sp0)) :=
  propLogic94 _ _ _ Shared02.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact192 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact193 : ¬(SequentialSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact194 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact195 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact64 («conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact196 : ¬(SeqCompactSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact47 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact197 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic97 _ _ _ Shared00.fact201 Shared02.fact54 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact198 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic120 _ _ _ Shared02.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact199 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact200 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact61 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact201 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact202 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact203 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact65 («conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact204 : ZeroDimensionalSpace (sp0) :=
  propLogic90 _ _ _ Shared00.fact211 Shared02.fact67 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact205 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic94 _ _ _ Shared02.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact206 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact52 («conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact207 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared00.fact183 Shared02.fact40 Shared02.fact63 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact208 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact209 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact210 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact211 : ¬(PreconnectedSpace (sp0)) :=
  have _h481 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  have _h482 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact212 : CompactSpace (sp0) :=
  propLogic90 _ _ _ Shared00.fact183 Shared02.fact40 («conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact213 : T2Space (sp0) :=
  propLogic90 _ _ _ Shared00.fact184 Shared02.fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact214 : ¬(IndiscreteTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic12 _ _ Shared02.fact47 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact215 : ¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ _ Shared02.fact67 fact214 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact216 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
private theorem fact217 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic10 _ _ fact216 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact218 : ¬(Finite (sp1)) :=
  propLogic63 _ _ _ fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact219 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
private theorem fact220 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
private theorem fact221 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
private theorem fact222 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic51 _ _ _ fact220 fact221 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact223 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic29 _ _ _ fact219 fact222 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact224 : ¬(Countable (sp1)) :=
  propLogic63 _ _ _ fact223 («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact225 : ¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) :=
  propLogic32 _ _ fact220 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact226 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ fact225 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact227 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.weightAtMostContinuum
private theorem fact228 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic65 _ _ _ fact227 Shared00.fact195 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact229 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic32 _ _ fact220 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact230 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact231 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic12 _ _ fact230 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact232 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic63 _ _ _ fact231 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact233 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact196 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact234 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
private theorem fact235 : ∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact236 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic65 _ _ _ fact235 Shared00.fact193 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact237 : ¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic5 _ _ _ _ fact219 fact221 fact225 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact238 : ¬(FirstCountableTopology (sp1)) :=
  propLogic63 _ _ _ fact237 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact239 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic50 _ _ _ _ _ fact219 fact221 fact235 fact225 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (h4 := h4))
private theorem fact240 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic63 _ _ _ fact239 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact241 : CountablyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic7 _ _ fact219 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact242 : ¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic22 _ _ _ fact241 fact222 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact243 : ¬(SequentialSpace (sp1)) :=
  propLogic63 _ _ _ fact242 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact244 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic34 _ _ fact220 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact245 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic63 _ _ _ fact244 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact246 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic35 _ _ _ _ fact219 fact221 fact222 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact247 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic63 _ _ _ fact246 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact248 : ¬(SeqCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact222 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact249 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic72 _ _ _ fact216 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact250 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic72 _ _ _ fact220 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact251 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic63 _ _ _ fact230 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact252 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4 _ _ _ fact221 fact229 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact253 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic63 _ _ _ fact252 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact254 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic63 _ _ _ fact229 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact255 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact256 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic63 _ _ _ fact255 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact257 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic26 _ _ _ _ fact219 fact221 fact222 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact258 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic63 _ _ _ fact257 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact259 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
private theorem fact260 : ZeroDimensionalSpace (sp1) :=
  propLogic65 _ _ _ fact259 Shared00.fact211 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact261 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic3 _ _ fact216 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact262 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic8 _ _ _ fact221 fact261 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact263 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic63 _ _ _ fact262 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact264 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact265 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 _ _ _ _ fact264 fact221 fact216 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact266 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic63 _ _ _ fact265 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := by
  have h582 : (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CantorCubeContinuum.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
  have h581 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) fact229 h582
  exact h581
private theorem fact268 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ fact219 Shared00.fact183 fact267 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact269 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact270 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4 _ _ _ fact227 fact225 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact271 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact272 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact271 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact273 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact270 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact274 : ¬(PreconnectedSpace (sp1)) :=
  have _h595 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  have _h596 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact275 : CompactSpace (sp1) :=
  propLogic65 _ _ _ fact219 Shared00.fact183 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact276 : T2Space (sp1) :=
  propLogic65 _ _ _ fact221 Shared00.fact184 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact277 : ¬(Finite (sp2)) :=
  propLogic63 _ _ _ Shared03.fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact278 : ¬(Countable (sp2)) :=
  propLogic63 _ _ _ Shared03.fact85 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact279 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared03.fact77 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact280 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic61 _ _ _ Shared03.fact213 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact281 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact88 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact282 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact84 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact283 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ Shared03.fact73 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact284 : ¬(FirstCountableTopology (sp2)) :=
  propLogic63 _ _ _ Shared03.fact93 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact285 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact97 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact286 : ¬(SequentialSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact111 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact287 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact86 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact288 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact108 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact289 : ¬(SeqCompactSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact107 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact290 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp2)) :=
  propLogic68 _ _ _ Shared03.fact95 Shared03.fact208 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact291 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic72 _ _ _ Shared03.fact76 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact292 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact106 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact293 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact99 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact294 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact78 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact295 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact100 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact296 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact110 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact298 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic63 _ _ _ Shared03.fact92 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact299 : TopologyByExample.FSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact70 Shared03.fact205 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact300 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared03.fact71 Shared03.fact202 Shared03.fact104 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact301 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact74 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact302 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact90 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact303 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact83 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact304 : ¬(PreconnectedSpace (sp2)) :=
  have _h657 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  have _h658 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact305 : CompactSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact71 Shared03.fact202 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact306 : T2Space (sp2) :=
  propLogic65 _ _ _ Shared03.fact72 Shared03.fact206 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact307 : ¬(Finite (sp8)) :=
  propLogic89 _ _ _ Shared03.fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact308 : ¬(Countable (sp8)) :=
  propLogic89 _ _ _ Shared03.fact85 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact309 : ¬(Cardinal.mk (sp8) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared03.fact77 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact310 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic90 _ _ _ Shared03.fact82 Shared02.fact136 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact311 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact88 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact312 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact84 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact313 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared03.fact73 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact314 : ¬(FirstCountableTopology (sp8)) :=
  propLogic89 _ _ _ Shared03.fact93 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact315 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact97 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact316 : ¬(SequentialSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact111 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact317 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact86 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact318 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact108 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact319 : ¬(SeqCompactSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact107 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact320 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp8)) :=
  propLogic97 _ _ _ Shared03.fact95 Shared02.fact127 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact321 : TopologyByExample.ContainsBetaNat (sp8) :=
  propLogic96 _ _ _ Shared03.fact76 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact322 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact106 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact99 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact324 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact78 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact325 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact100 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact326 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact110 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact327 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact328 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic89 _ _ _ Shared03.fact92 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact329 : TopologyByExample.FSpace (sp8) :=
  propLogic90 _ _ _ Shared03.fact70 Shared02.fact124 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact330 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ Shared03.fact71 Shared02.fact112 Shared03.fact104 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact331 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact74 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact332 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact90 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact333 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact83 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact334 : ¬(PreconnectedSpace (sp8)) :=
  have _h719 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  have h721 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h721
  have _h720 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h721
    exact (inferInstance))
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact335 : CompactSpace (sp8) :=
  propLogic90 _ _ _ Shared03.fact71 Shared02.fact112 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact336 : T2Space (sp8) :=
  propLogic90 _ _ _ Shared03.fact72 Shared02.fact132 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact337 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.dyadicSpace
private theorem fact338 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
private theorem fact339 : ¬(Finite (sp4)) :=
  propLogic63 _ _ _ fact7 («conditional_rule.sum-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact340 : ¬(Countable (sp4)) :=
  propLogic63 _ _ _ fact6 («conditional_rule.sum-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact341 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic65 _ _ _ fact12 Shared02.fact187 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact342 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic65 _ _ _ fact15 Shared02.fact222 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact343 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact217 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact344 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact200 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact345 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ Shared02.fact199 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact346 : ¬(FirstCountableTopology (sp4)) :=
  propLogic61 _ _ _ Shared02.fact194 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact347 : FrechetUrysohnSpace (sp4) :=
  propLogic65 _ _ _ fact34 Shared02.fact202 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact348 : SequentialSpace (sp4) :=
  propLogic65 _ _ _ fact35 Shared02.fact203 («conditional_rule.sum-sequential» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact349 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic65 _ _ _ fact101 Shared02.fact204 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact350 : TopologyByExample.RadialSpace TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact351 : TopologyByExample.RadialSpace (sp4) :=
  propLogic65 _ _ _ fact350 Shared02.fact220 («conditional_rule.sum-radial» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact352 : SeqCompactSpace (sp4) :=
  propLogic65 _ _ _ fact37 Shared02.fact221 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact353 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic72 _ _ _ fact43 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact354 : PerfectlyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact355 : CompletelyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact354 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact356 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.BucketHandle.Space) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact357 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic68 _ _ _ fact356 Shared02.fact198 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact358 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact219 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact359 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact360 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic65 _ _ _ fact359 Shared02.fact190 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact361 : CompletelyNormalSpace (sp4) :=
  propLogic65 _ _ _ fact355 Shared02.fact192 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact362 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact216 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact363 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic63 _ _ _ fact56 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact364 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ fact60 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact365 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic63 _ _ _ fact63 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact366 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic63 _ _ _ fact69 («conditional_rule.sum-f-space» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact367 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ fact0 Shared02.fact189 fact5 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact368 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact208 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact369 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact209 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact370 : TopologyByExample.EberleinCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact371 : TopologyByExample.CorsonCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact372 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic65 _ _ _ fact371 Shared02.fact188 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact373 : ¬(PreconnectedSpace (sp4)) :=
  have _h796 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h797 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact374 : CompactSpace (sp4) :=
  propLogic65 _ _ _ fact0 Shared02.fact189 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact375 : T2Space (sp4) :=
  propLogic65 _ _ _ fact2 Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
-- 0011011000001100000000000000: product(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact8, fact9, fact14, fact17, fact20, fact23, fact24, fact26, fact29, fact32, fact33, fact28, fact39, fact44, fact47, fact48, fact50, fact52, fact54, fact57, fact61, fact64, fact70, fact71, fact75, fact78, fact81, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (12396 : Nat).testBit i.val) :=
  Core.mk_realises 12396 (dec_false fact8) (dec_false fact9) (dec_true fact14) (dec_true fact17) (dec_false fact20) (dec_true fact23) (dec_true fact24) (dec_false fact26) (dec_false fact29) (dec_false fact32) (dec_false fact33) (dec_false fact28) (dec_true fact39) (dec_true fact44) (dec_false fact47) (dec_false fact48) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact57) (dec_false fact61) (dec_false fact64) (dec_false fact70) (dec_false fact71) (dec_false fact75) (dec_false fact78) (dec_false fact81) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact88, fact46⟩, realises3⟩
-- 0011011001101100000000000000: product(bucket-handle, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact98, fact99, fact102, fact97, fact103, fact104, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13932 : Nat).testBit i.val) :=
  Core.mk_realises 13932 (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_true fact92) (dec_false fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact98) (dec_true fact99) (dec_true fact102) (dec_false fact97) (dec_true fact103) (dec_true fact104) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13932 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact120, fact105⟩, realises6⟩
-- 0000000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  Core.mk_realises 1064960 (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact149, fact150⟩, realises43⟩
-- 0001000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact151, fact152, fact153, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  Core.mk_realises 1064968 (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact182, fact183⟩, realises44⟩
-- 0001001000000010000010000000: sum(measure-algebra-stone-space, beta-nat-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) := ⟨fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  Core.mk_realises 1065032 (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), inferInstance, ⟨fact212, fact213⟩, realises46⟩
-- 0001011000000010000010000000: beta-nat-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space)) := ⟨Shared02.fact53, Shared02.fact48, Shared02.fact39, fact156, Shared02.fact57, Shared02.fact43, Shared02.fact44, Shared02.fact60, Shared02.fact45, Shared02.fact66, Shared02.fact49, Shared02.fact64, Shared02.fact47, Shared02.fact54, Shared02.fact38, Shared02.fact56, Shared02.fact61, Shared02.fact41, Shared02.fact62, Shared02.fact65, Shared02.fact67, Shared02.fact59, Shared02.fact52, Shared02.fact63, Shared02.fact55, Shared02.fact58, Shared02.fact46, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (TopologyByExample.BetaNatIdentifiedPair.Space) = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  Core.mk_realises 1065064 (dec_false Shared02.fact53) (dec_false Shared02.fact48) (dec_false Shared02.fact39) (dec_true fact156) (dec_false Shared02.fact57) (dec_true Shared02.fact43) (dec_true Shared02.fact44) (dec_false Shared02.fact60) (dec_false Shared02.fact45) (dec_false Shared02.fact66) (dec_false Shared02.fact49) (dec_false Shared02.fact64) (dec_false Shared02.fact47) (dec_false Shared02.fact54) (dec_true Shared02.fact38) (dec_false Shared02.fact56) (dec_false Shared02.fact61) (dec_false Shared02.fact41) (dec_false Shared02.fact62) (dec_false Shared02.fact65) (dec_true Shared02.fact67) (dec_false Shared02.fact59) (dec_false Shared02.fact52) (dec_false Shared02.fact63) (dec_false Shared02.fact55) (dec_false Shared02.fact58) (dec_false Shared02.fact46) (dec_false fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaNatIdentifiedPair.Space), inferInstance, ⟨Shared02.fact40, Shared02.fact42⟩, realises47⟩
-- 0001001000000110000010000000: sum(cantor-cube-continuum, measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) := ⟨fact218, fact224, fact226, fact228, fact232, fact233, fact236, fact238, fact240, fact243, fact245, fact247, fact248, fact249, fact250, fact251, fact253, fact254, fact256, fact258, fact260, fact263, fact266, fact268, fact269, fact272, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  Core.mk_realises 1073224 (dec_false fact218) (dec_false fact224) (dec_false fact226) (dec_true fact228) (dec_false fact232) (dec_false fact233) (dec_true fact236) (dec_false fact238) (dec_false fact240) (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_true fact250) (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_false fact256) (dec_false fact258) (dec_true fact260) (dec_false fact263) (dec_false fact266) (dec_false fact268) (dec_false fact269) (dec_false fact272) (dec_false fact273) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact275, fact276⟩, realises51⟩
-- 0000000000000010000000100000: sum(beta-half-line-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  Core.mk_realises 4210688 (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact305, fact306⟩, realises72⟩
-- 0001000000000010000000100000: sum(beta-half-line-remainder, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) := ⟨fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  Core.mk_realises 4210696 (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), inferInstance, ⟨fact335, fact336⟩, realises73⟩
-- 0001011000000110000010001000: cantor-cube-continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(Finite TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space)) := ⟨fact217, fact223, fact225, fact227, fact231, fact234, fact235, fact237, fact239, fact242, fact244, fact246, fact222, fact216, fact220, fact230, fact252, fact229, fact255, fact257, fact259, fact262, fact265, fact267, fact337, fact271, fact270, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.CantorCubeContinuum.Space) = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  Core.mk_realises 17850472 (dec_false fact217) (dec_false fact223) (dec_false fact225) (dec_true fact227) (dec_false fact231) (dec_true fact234) (dec_true fact235) (dec_false fact237) (dec_false fact239) (dec_false fact242) (dec_false fact244) (dec_false fact246) (dec_false fact222) (dec_true fact216) (dec_true fact220) (dec_false fact230) (dec_false fact252) (dec_false fact229) (dec_false fact255) (dec_false fact257) (dec_true fact259) (dec_false fact262) (dec_false fact265) (dec_false fact267) (dec_true fact337) (dec_false fact271) (dec_false fact270) (dec_false fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeContinuum.Space), inferInstance, ⟨fact219, fact221⟩, realises95⟩
-- 0011000011111100110000000010: sum(bucket-handle, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(Finite ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact351, fact352, fact353, fact357, fact358, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  Core.mk_realises 67321612 (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_true fact347) (dec_true fact348) (dec_true fact349) (dec_true fact351) (dec_true fact352) (dec_true fact353) (dec_false fact357) (dec_false fact358) (dec_true fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact372) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact374, fact375⟩, realises100⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
