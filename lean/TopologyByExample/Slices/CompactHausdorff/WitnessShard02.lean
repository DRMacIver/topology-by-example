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
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.FranklinRajagopalan
import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.StoneCechRemainder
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
  propLogic17 _ _ fact0 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact2 : ¬(Finite TopologyByExample.BucketHandle.Space) :=
  propLogic9 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty TopologyByExample.BucketHandle.Space := by
  have h6 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h8 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h8
private theorem fact5 : ¬(Finite (sp6)) :=
  have _h7 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h9 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic96 _ _ _ fact2 («conditional_rule.product-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact6 : ¬(Countable (sp6)) :=
  have _h12 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h13 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic96 _ _ _ fact1 («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact7 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact8 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact9 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact10 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact11 : FirstCountableTopology TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact12 : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum :=
  propLogic50 _ _ _ _ fact7 fact9 fact11 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact13 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic16 _ _ _ fact12 Shared02.fact1 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2))
private theorem fact14 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact15 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic16 _ _ _ fact14 Shared02.fact36 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h28 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h29 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic94 _ _ _ Shared02.fact18 («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact17 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact18 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic16 _ _ _ fact17 Shared02.fact30 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact19 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)))
private theorem fact20 : ¬(FirstCountableTopology (sp6)) :=
  have _h38 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  propLogic58 _ _ Shared02.fact26 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact21 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h42 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h43 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic95 _ _ _ Shared02.fact3 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact22 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic17 _ _ fact21 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact23 : ¬(SequentialSpace (sp6)) :=
  have _h47 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h48 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic95 _ _ _ Shared02.fact31 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact24 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h51 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h52 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic95 _ _ _ Shared02.fact12 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact25 : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact26 : SequentialSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact27 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact28 : SeqCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic29 _ _ _ fact26 fact27 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact29 : SeqCompactSpace (sp6) :=
  propLogic16 _ _ _ fact28 Shared02.fact32 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact30 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact31 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact32 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) :=
  propLogic17 _ _ fact31 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact33 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space :=
  propLogic27 _ _ _ fact30 fact32 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)) (h2 := h2))
private theorem fact34 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h71 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h72 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic104 _ _ _ fact33 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact35 : T2Space (sp6) :=
  propLogic16 _ _ _ fact9 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact36 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic41 _ _ _ fact35 fact29 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact37 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h79 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  propLogic58 _ _ Shared02.fact17 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact38 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h82 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h83 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic95 _ _ _ Shared02.fact28 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact39 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact40 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic17 _ _ fact39 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact41 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic158 _ _ _ _ _ _ _ _ _ Shared02.fact17 fact30 fact11 fact40 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact42 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h90 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h91 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic95 _ _ _ Shared02.fact29 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact43 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic68 _ _ _ fact10 fact1 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact44 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h96 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h97 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic96 _ _ _ fact43 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact45 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact46 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
private theorem fact47 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic17 _ _ fact46 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact48 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic18 _ _ _ fact45 fact47 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h104 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h105 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic96 _ _ _ fact48 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact50 : ¬(PreirreducibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic17 _ _ fact39 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact51 : ¬(ExtremallyDisconnected TopologyByExample.BucketHandle.Space) :=
  propLogic21 _ _ _ fact45 fact50 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact52 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h112 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic58 _ _ fact51 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact53 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact55 : CompletelyRegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic16 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact56 : ∀ S : Set (Set TopologyByExample.BucketHandle.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact57 : ¬(TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) :=
  propLogic143 _ _ _ _ fact55 fact56 fact51 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (h3 := h3))
private theorem fact58 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h125 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h126 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic105 _ _ _ fact57 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h130 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h129 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic21 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact45 fact39 h130
  exact h129
private theorem fact60 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h131 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h132 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic106 _ _ _ _ _ fact7 fact59 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact61 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h135 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h136 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic94 _ _ _ Shared02.fact15 («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact62 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h139 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h140 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic94 _ _ _ Shared02.fact19 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact63 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h143 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h144 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic94 _ _ _ Shared02.fact5 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact64 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic59 _ _ Shared02.fact21 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact65 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic8 _ _ _ Shared02.fact14 fact64 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact66 : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic48 _ _ Shared02.fact24 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact67 : ¬(PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic11 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact68 : ¬(PreconnectedSpace (sp6)) :=
  have _h155 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h156 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition4
  propLogic94 _ _ _ fact67 («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact69 : CompactSpace (sp6) :=
  propLogic16 _ _ _ fact7 Shared02.fact2 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition70 : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h162 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h162
private theorem fact71 : ¬(Finite (sp7)) :=
  have _h161 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h163 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic96 _ _ _ fact2 («conditional_rule.product-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact72 : ¬(Countable (sp7)) :=
  have _h166 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h167 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic96 _ _ _ fact1 («conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact73 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic16 _ _ _ fact12 Shared00.fact99 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact74 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic16 _ _ _ fact14 Shared00.fact131 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact75 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h174 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h175 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic94 _ _ _ Shared00.fact107 («conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic16 _ _ _ fact17 Shared00.fact115 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact77 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp7)))
private theorem fact78 : ¬(FirstCountableTopology (sp7)) :=
  have _h182 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  propLogic58 _ _ Shared00.fact123 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact79 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  have _h186 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h187 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic95 _ _ _ Shared00.fact130 («conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact80 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic17 _ _ fact79 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact81 : SequentialSpace (sp7) :=
  propLogic97 _ _ _ _ _ _ _ _ _ fact7 fact9 fact11 Shared00.fact117 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact82 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact83 : TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact84 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic99 _ _ _ _ _ _ _ fact7 fact9 fact83 Shared00.fact118 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact85 : SeqCompactSpace (sp7) :=
  propLogic16 _ _ _ fact28 Shared00.fact124 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact86 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h201 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h202 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic104 _ _ _ fact33 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact87 : T2Space (sp7) :=
  propLogic16 _ _ _ fact9 Shared00.fact103 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact88 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic41 _ _ _ fact87 fact85 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7)))
private theorem fact89 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h209 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  propLogic58 _ _ Shared00.fact129 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact90 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  have _h212 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h213 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic95 _ _ _ Shared00.fact126 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact91 : ¬(CompletelyNormalSpace (sp7)) :=
  have _h216 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  propLogic58 _ _ Shared00.fact101 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact92 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h219 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h220 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact93 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h223 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h224 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic96 _ _ _ fact43 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h227 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h228 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic96 _ _ _ fact48 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact95 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h231 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic58 _ _ fact51 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact96 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h234 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h235 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic105 _ _ _ fact57 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact97 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h238 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h239 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic106 _ _ _ _ _ fact7 fact59 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact98 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h242 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h243 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic94 _ _ _ Shared00.fact106 («conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact99 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  have _h246 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h247 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic94 _ _ _ Shared00.fact119 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact100 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  have _h250 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h251 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic94 _ _ _ Shared00.fact112 («conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact101 : ¬(PreconnectedSpace (sp7)) :=
  have _h254 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h255 : Nonempty TopologyByExample.FranklinCompact.Space := condition70
  propLogic94 _ _ _ Shared00.fact109 («conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact102 : CompactSpace (sp7) :=
  propLogic16 _ _ _ fact7 Shared00.fact100 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact103 : ¬(Finite (sp3)) :=
  propLogic96 _ _ _ Shared03.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact104 : ¬(Countable (sp3)) :=
  propLogic96 _ _ _ Shared03.fact89 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact105 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared03.fact80 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact106 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic94 _ _ _ Shared03.fact293 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact107 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact97 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact108 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic94 _ _ _ Shared03.fact289 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact109 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ Shared03.fact283 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact110 : ¬(FirstCountableTopology (sp3)) :=
  propLogic96 _ _ _ Shared03.fact101 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact111 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact86 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact112 : ¬(SequentialSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact107 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact113 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact90 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact114 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact105 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact115 : ¬(SeqCompactSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact88 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact116 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp3)) :=
  propLogic101 _ _ _ Shared03.fact94 Shared03.fact288 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact117 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic104 _ _ _ Shared03.fact79 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact118 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact96 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact119 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact102 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact120 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact82 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact121 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact103 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact122 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact106 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact123 : ZeroDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared03.fact108 Shared03.fact294 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact124 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic96 _ _ _ Shared03.fact99 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact125 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact92 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact126 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ Shared03.fact81 Shared03.fact282 Shared03.fact104 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact127 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact95 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact128 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact98 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact129 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact87 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := by
  have h314 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  exact h314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty TopologyByExample.StoneCechUncountable.Space := by
  have h316 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  exact h316
private theorem fact132 : ¬(PreconnectedSpace (sp3)) :=
  have _h315 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := condition130
  have _h317 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition131
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact133 : CompactSpace (sp3) :=
  propLogic98 _ _ _ Shared03.fact81 Shared03.fact282 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact134 : T2Space (sp3) :=
  propLogic98 _ _ _ Shared03.fact83 Shared03.fact286 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact135 : ¬(Finite (sp5)) :=
  propLogic96 _ _ _ Shared03.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact136 : ¬(Countable (sp5)) :=
  propLogic96 _ _ _ Shared03.fact89 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact137 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared03.fact80 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact138 : CompletelyRegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic0 _ _ Shared03.fact108 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact139 : RegularSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact140 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic29 _ _ _ Shared03.fact84 fact139 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact141 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic98 _ _ _ fact140 Shared02.fact287 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact142 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact97 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact143 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic94 _ _ _ Shared02.fact303 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact144 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ Shared02.fact289 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact145 : ¬(FirstCountableTopology (sp5)) :=
  propLogic96 _ _ _ Shared03.fact101 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact146 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact86 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact147 : ¬(SequentialSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact107 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact148 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact90 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact149 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact105 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact150 : ¬(SeqCompactSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact88 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact151 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp5)) :=
  propLogic101 _ _ _ Shared03.fact94 Shared02.fact301 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact152 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic104 _ _ _ Shared03.fact79 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact153 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact96 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact154 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact102 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact155 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact82 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact156 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact103 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact157 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact106 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact158 : ZeroDimensionalSpace (sp5) :=
  propLogic98 _ _ _ Shared03.fact108 Shared02.fact310 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact159 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic96 _ _ _ Shared03.fact99 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact160 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact92 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact161 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ Shared03.fact81 Shared02.fact280 Shared03.fact104 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact162 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact95 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact163 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact98 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact164 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact87 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition165 : Nonempty TopologyByExample.StoneCechRemainder := by
  have h385 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  exact h385
private theorem fact166 : ¬(PreconnectedSpace (sp5)) :=
  have _h384 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := condition130
  have _h386 : Nonempty TopologyByExample.StoneCechRemainder := condition165
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact167 : CompactSpace (sp5) :=
  propLogic98 _ _ _ Shared03.fact81 Shared02.fact280 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact168 : T2Space (sp5) :=
  propLogic98 _ _ _ Shared03.fact83 Shared02.fact283 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact169 : ¬(Finite (sp0)) :=
  propLogic87 _ _ _ Shared03.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact170 : ¬(Countable (sp0)) :=
  propLogic87 _ _ _ Shared03.fact89 («conditional_rule.sum-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact171 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ Shared03.fact80 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact172 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic117 _ _ _ Shared02.fact175 fact140 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact173 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact97 («conditional_rule.sum-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact174 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic76 _ _ _ Shared02.fact176 («conditional_rule.sum-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact175 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic117 _ _ _ Shared02.fact173 Shared03.fact85 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact176 : ¬(FirstCountableTopology (sp0)) :=
  propLogic87 _ _ _ Shared03.fact101 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact177 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact86 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact178 : ¬(SequentialSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact107 («conditional_rule.sum-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact179 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact90 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact180 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact105 («conditional_rule.sum-radial» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact181 : ¬(SeqCompactSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact88 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact182 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic119 _ _ _ Shared02.fact181 Shared03.fact94 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact183 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic140 _ _ _ Shared03.fact79 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact184 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact96 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact185 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact102 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact186 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact82 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact187 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact103 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact106 («conditional_rule.sum-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact189 : ZeroDimensionalSpace (sp0) :=
  propLogic117 _ _ _ Shared02.fact191 Shared03.fact108 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact190 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic87 _ _ _ Shared03.fact99 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact191 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact92 («conditional_rule.sum-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact192 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared02.fact163 Shared03.fact81 Shared03.fact104 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact193 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact95 («conditional_rule.sum-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact194 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact98 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact195 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic87 _ _ _ Shared03.fact87 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition196 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := by
  have h447 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  exact h447
private theorem fact197 : ¬(PreconnectedSpace (sp0)) :=
  have _h448 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := condition196
  have _h449 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := condition130
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact198 : CompactSpace (sp0) :=
  propLogic117 _ _ _ Shared02.fact163 Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact199 : T2Space (sp0) :=
  propLogic117 _ _ _ Shared02.fact164 Shared03.fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (Y := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact200 : ¬(IndiscreteTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic17 _ _ Shared03.fact88 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact201 : ¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic11 _ _ _ Shared03.fact108 fact200 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
private theorem fact202 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
private theorem fact203 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic33 _ _ fact202 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact204 : ¬(Finite (sp1)) :=
  propLogic96 _ _ _ fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact205 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
private theorem fact206 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
private theorem fact207 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
private theorem fact208 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic53 _ _ _ fact206 fact207 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact209 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic55 _ _ _ fact205 fact208 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact210 : ¬(Countable (sp1)) :=
  propLogic96 _ _ _ fact209 («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact211 : ¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) :=
  propLogic52 _ _ fact206 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact212 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ fact211 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact213 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.weightAtMostContinuum
private theorem fact214 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic98 _ _ _ fact213 Shared02.fact175 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact215 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic52 _ _ fact206 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact216 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 _ _ fact215 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact217 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic17 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact218 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic96 _ _ _ fact217 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact219 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact176 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact220 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
private theorem fact221 : ∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact222 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic98 _ _ _ fact221 Shared02.fact173 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact223 : T1Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact224 : ¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic19 _ _ _ _ fact205 fact223 fact211 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact225 : ¬(FirstCountableTopology (sp1)) :=
  propLogic96 _ _ _ fact224 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact226 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic80 _ _ _ _ _ fact205 fact207 fact221 fact211 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (h4 := h4))
private theorem fact227 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic96 _ _ _ fact226 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact228 : CountablyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact229 : ¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic21 _ _ _ fact228 fact208 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact230 : ¬(SequentialSpace (sp1)) :=
  propLogic96 _ _ _ fact229 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact231 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic37 _ _ fact206 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact232 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic96 _ _ _ fact231 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact233 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic54 _ _ _ _ fact205 fact207 fact208 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact234 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic96 _ _ _ fact233 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact235 : ¬(SeqCompactSpace (sp1)) :=
  propLogic96 _ _ _ fact208 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact236 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic104 _ _ _ fact202 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact237 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic104 _ _ _ fact206 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact238 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic96 _ _ _ fact216 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact239 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic22 _ _ _ fact207 fact215 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact240 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic96 _ _ _ fact239 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact241 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic96 _ _ _ fact215 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact242 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 _ _ fact231 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact243 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic96 _ _ _ fact242 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact244 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic55 _ _ _ fact205 fact208 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact245 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic96 _ _ _ fact244 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact246 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
private theorem fact247 : ZeroDimensionalSpace (sp1) :=
  propLogic98 _ _ _ fact246 Shared02.fact191 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact248 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic5 _ _ fact202 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact249 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic11 _ _ _ fact207 fact248 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact250 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic96 _ _ _ fact249 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact251 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact252 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic13 _ _ _ _ fact251 fact207 fact202 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact253 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic96 _ _ _ fact252 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := by
  have h551 : (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeContinuum.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
  have h550 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := propLogic9 (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) fact215 h551
  exact h550
private theorem fact255 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ fact205 Shared02.fact163 fact254 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact256 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact177 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact257 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic22 _ _ _ fact213 fact211 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact258 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 _ _ fact257 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact259 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic96 _ _ _ fact258 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact260 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic96 _ _ _ fact257 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition261 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h564 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h564
private theorem fact262 : ¬(PreconnectedSpace (sp1)) :=
  have _h565 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition261
  have _h566 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := condition196
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact263 : CompactSpace (sp1) :=
  propLogic98 _ _ _ fact205 Shared02.fact163 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact264 : T2Space (sp1) :=
  propLogic98 _ _ _ fact207 Shared02.fact164 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact265 : ¬(Finite (sp2)) :=
  propLogic96 _ _ _ Shared03.fact42 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact266 : ¬(Countable (sp2)) :=
  propLogic96 _ _ _ Shared03.fact52 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact267 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared03.fact44 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact268 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic94 _ _ _ Shared03.fact293 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact269 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact55 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact270 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact51 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact271 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared03.fact40 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact272 : ¬(FirstCountableTopology (sp2)) :=
  propLogic96 _ _ _ Shared03.fact61 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact273 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact64 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact274 : ¬(SequentialSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact78 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact275 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact53 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact276 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact75 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact277 : ¬(SeqCompactSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact74 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact278 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp2)) :=
  propLogic101 _ _ _ Shared03.fact62 Shared03.fact288 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact279 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic104 _ _ _ Shared03.fact43 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact280 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact73 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact281 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact66 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact282 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact45 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact283 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact67 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact284 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact77 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact285 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact76 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact286 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic96 _ _ _ Shared03.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact287 : TopologyByExample.FSpace (sp2) :=
  propLogic98 _ _ _ Shared03.fact37 Shared03.fact285 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact288 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ Shared03.fact38 Shared03.fact282 Shared03.fact71 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact289 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact41 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact290 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact57 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact291 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact50 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition292 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := by
  have h627 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  exact h627
private theorem fact293 : ¬(PreconnectedSpace (sp2)) :=
  have _h628 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := condition292
  have _h629 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition131
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact294 : CompactSpace (sp2) :=
  propLogic98 _ _ _ Shared03.fact38 Shared03.fact282 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact295 : T2Space (sp2) :=
  propLogic98 _ _ _ Shared03.fact39 Shared03.fact286 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact296 : ¬(Finite (sp8)) :=
  propLogic76 _ _ _ Shared03.fact42 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact297 : ¬(Countable (sp8)) :=
  propLogic76 _ _ _ Shared03.fact52 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact298 : ¬(Cardinal.mk (sp8) ≤ Cardinal.continuum) :=
  propLogic76 _ _ _ Shared03.fact44 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact299 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic117 _ _ _ Shared03.fact49 Shared02.fact271 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact300 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact55 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact301 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact51 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact302 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic76 _ _ _ Shared03.fact40 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact303 : ¬(FirstCountableTopology (sp8)) :=
  propLogic76 _ _ _ Shared03.fact61 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact304 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact64 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact305 : ¬(SequentialSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact78 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact306 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact53 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact307 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact75 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact308 : ¬(SeqCompactSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact74 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact309 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp8)) :=
  propLogic119 _ _ _ Shared03.fact62 Shared01.fact166 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact310 : TopologyByExample.ContainsBetaNat (sp8) :=
  propLogic118 _ _ _ Shared03.fact43 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact311 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact73 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact312 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact66 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact313 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact45 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact314 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact67 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact315 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact77 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact76 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact317 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic76 _ _ _ Shared03.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact318 : TopologyByExample.FSpace (sp8) :=
  propLogic117 _ _ _ Shared03.fact37 Shared01.fact162 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact319 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic120 _ _ _ _ _ Shared03.fact38 Shared03.fact217 Shared03.fact71 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact320 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact41 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact321 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact57 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact322 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic76 _ _ _ Shared03.fact50 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition323 : Nonempty Bool := by
  have h692 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h692
  have h691 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h692
    exact (inferInstance))
  exact h691
private theorem fact324 : ¬(PreconnectedSpace (sp8)) :=
  have _h690 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := condition292
  have _h693 : Nonempty Bool := condition323
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact325 : CompactSpace (sp8) :=
  propLogic117 _ _ _ Shared03.fact38 Shared03.fact217 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact326 : T2Space (sp8) :=
  propLogic117 _ _ _ Shared03.fact39 Shared03.fact236 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (Bool)))
private theorem fact327 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.dyadicSpace
private theorem fact328 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
private theorem fact329 : ¬(Finite (sp4)) :=
  propLogic96 _ _ _ fact2 («conditional_rule.sum-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact330 : ¬(Countable (sp4)) :=
  propLogic96 _ _ _ fact1 («conditional_rule.sum-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact331 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic98 _ _ _ fact12 Shared03.fact295 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact332 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic98 _ _ _ fact14 Shared03.fact330 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact333 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic94 _ _ _ Shared03.fact325 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact334 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic94 _ _ _ Shared03.fact308 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact335 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ Shared03.fact307 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact336 : ¬(FirstCountableTopology (sp4)) :=
  propLogic94 _ _ _ Shared03.fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact337 : FrechetUrysohnSpace (sp4) :=
  propLogic98 _ _ _ fact25 Shared03.fact310 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact338 : SequentialSpace (sp4) :=
  propLogic98 _ _ _ fact26 Shared03.fact311 («conditional_rule.sum-sequential» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact339 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic98 _ _ _ fact83 Shared03.fact312 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact340 : TopologyByExample.RadialSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact341 : TopologyByExample.RadialSpace (sp4) :=
  propLogic98 _ _ _ fact340 Shared03.fact328 («conditional_rule.sum-radial» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact342 : SeqCompactSpace (sp4) :=
  propLogic98 _ _ _ fact28 Shared03.fact329 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact343 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic104 _ _ _ fact33 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact344 : PerfectlyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact345 : CompletelyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact346 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ fact345 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact347 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic101 _ _ _ fact346 Shared03.fact306 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact348 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic94 _ _ _ Shared03.fact327 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact349 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact350 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic98 _ _ _ fact349 Shared03.fact298 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact351 : CompletelyNormalSpace (sp4) :=
  propLogic98 _ _ _ fact345 Shared03.fact300 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact352 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic94 _ _ _ Shared03.fact324 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact353 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic96 _ _ _ fact43 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic96 _ _ _ fact48 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact355 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic96 _ _ _ fact51 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact356 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic96 _ _ _ fact57 («conditional_rule.sum-f-space» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact357 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ fact7 Shared03.fact297 fact59 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact358 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic94 _ _ _ Shared03.fact316 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact359 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic94 _ _ _ Shared03.fact317 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact360 : TopologyByExample.EberleinCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic6 _ _ _ fact7 fact8 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact361 : TopologyByExample.CorsonCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact360 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact362 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic98 _ _ _ fact361 Shared03.fact296 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition363 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := by
  have h769 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  exact h769
private theorem fact364 : ¬(PreconnectedSpace (sp4)) :=
  have _h768 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h770 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition363
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact365 : CompactSpace (sp4) :=
  propLogic98 _ _ _ fact7 Shared03.fact297 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact366 : T2Space (sp4) :=
  propLogic98 _ _ _ fact9 Shared03.fact299 («conditional_rule.sum-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
-- 0011011000001100000000000000: product(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact5, fact6, fact13, fact15, fact16, fact18, fact19, fact20, fact22, fact23, fact24, fact21, fact29, fact34, fact36, fact37, fact38, fact41, fact42, fact44, fact49, fact52, fact58, fact60, fact61, fact62, fact63, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (12396 : Nat).testBit i.val) :=
  Core.mk_realises 12396 (dec_false fact5) (dec_false fact6) (dec_true fact13) (dec_true fact15) (dec_false fact16) (dec_true fact18) (dec_true fact19) (dec_false fact20) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact21) (dec_true fact29) (dec_true fact34) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact49) (dec_false fact52) (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact69, fact35⟩, realises3⟩
-- 0011011001101100000000000000: product(bucket-handle, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact80, fact81, fact84, fact79, fact85, fact86, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13932 : Nat).testBit i.val) :=
  Core.mk_realises 13932 (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_true fact76) (dec_true fact77) (dec_false fact78) (dec_false fact80) (dec_true fact81) (dec_true fact84) (dec_false fact79) (dec_true fact85) (dec_true fact86) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13932 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact102, fact87⟩, realises6⟩
-- 0000000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  Core.mk_realises 1064960 (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact133, fact134⟩, realises43⟩
-- 0001000000000010000010000000: sum(beta-nat-identified-pair, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact135, fact136, fact137, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  Core.mk_realises 1064968 (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact167, fact168⟩, realises44⟩
-- 0001001000000010000010000000: sum(measure-algebra-stone-space, beta-nat-identified-pair)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(Finite ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Countable ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), @OrderTopology ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)))) := ⟨fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)) = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  Core.mk_realises 1065032 (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MeasureAlgebraStoneSpace.Space) ⊕ (TopologyByExample.BetaNatIdentifiedPair.Space)), inferInstance, ⟨fact198, fact199⟩, realises46⟩
-- 0001011000000010000010000000: beta-nat-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.BetaNatIdentifiedPair.Space)) := ⟨Shared03.fact93, Shared03.fact89, Shared03.fact80, fact140, Shared03.fact97, Shared03.fact84, Shared03.fact85, Shared03.fact101, Shared03.fact86, Shared03.fact107, Shared03.fact90, Shared03.fact105, Shared03.fact88, Shared03.fact94, Shared03.fact79, Shared03.fact96, Shared03.fact102, Shared03.fact82, Shared03.fact103, Shared03.fact106, Shared03.fact108, Shared03.fact99, Shared03.fact92, Shared03.fact104, Shared03.fact95, Shared03.fact98, Shared03.fact87, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (TopologyByExample.BetaNatIdentifiedPair.Space) = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  Core.mk_realises 1065064 (dec_false Shared03.fact93) (dec_false Shared03.fact89) (dec_false Shared03.fact80) (dec_true fact140) (dec_false Shared03.fact97) (dec_true Shared03.fact84) (dec_true Shared03.fact85) (dec_false Shared03.fact101) (dec_false Shared03.fact86) (dec_false Shared03.fact107) (dec_false Shared03.fact90) (dec_false Shared03.fact105) (dec_false Shared03.fact88) (dec_false Shared03.fact94) (dec_true Shared03.fact79) (dec_false Shared03.fact96) (dec_false Shared03.fact102) (dec_false Shared03.fact82) (dec_false Shared03.fact103) (dec_false Shared03.fact106) (dec_true Shared03.fact108) (dec_false Shared03.fact99) (dec_false Shared03.fact92) (dec_false Shared03.fact104) (dec_false Shared03.fact95) (dec_false Shared03.fact98) (dec_false Shared03.fact87) (dec_false fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaNatIdentifiedPair.Space), inferInstance, ⟨Shared03.fact81, Shared03.fact83⟩, realises47⟩
-- 0001001000000110000010000000: sum(cantor-cube-continuum, measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) := ⟨fact204, fact210, fact212, fact214, fact218, fact219, fact222, fact225, fact227, fact230, fact232, fact234, fact235, fact236, fact237, fact238, fact240, fact241, fact243, fact245, fact247, fact250, fact253, fact255, fact256, fact259, fact260, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  Core.mk_realises 1073224 (dec_false fact204) (dec_false fact210) (dec_false fact212) (dec_true fact214) (dec_false fact218) (dec_false fact219) (dec_true fact222) (dec_false fact225) (dec_false fact227) (dec_false fact230) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_true fact237) (dec_false fact238) (dec_false fact240) (dec_false fact241) (dec_false fact243) (dec_false fact245) (dec_true fact247) (dec_false fact250) (dec_false fact253) (dec_false fact255) (dec_false fact256) (dec_false fact259) (dec_false fact260) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact263, fact264⟩, realises51⟩
-- 0000000000000010000000100000: sum(beta-half-line-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  Core.mk_realises 4210688 (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact294, fact295⟩, realises73⟩
-- 0001000000000010000000100000: sum(beta-half-line-remainder, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)))) := ⟨fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)) = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  Core.mk_realises 4210696 (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (Bool)), inferInstance, ⟨fact325, fact326⟩, realises74⟩
-- 0001011000000110000010001000: cantor-cube-continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(Finite TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space)) := ⟨fact203, fact209, fact211, fact213, fact217, fact220, fact221, fact224, fact226, fact229, fact231, fact233, fact208, fact202, fact206, fact216, fact239, fact215, fact242, fact244, fact246, fact249, fact252, fact254, fact327, fact258, fact257, fact328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow (TopologyByExample.CantorCubeContinuum.Space) = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  Core.mk_realises 17850472 (dec_false fact203) (dec_false fact209) (dec_false fact211) (dec_true fact213) (dec_false fact217) (dec_true fact220) (dec_true fact221) (dec_false fact224) (dec_false fact226) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_false fact208) (dec_true fact202) (dec_true fact206) (dec_false fact216) (dec_false fact239) (dec_false fact215) (dec_false fact242) (dec_false fact244) (dec_true fact246) (dec_false fact249) (dec_false fact252) (dec_false fact254) (dec_true fact327) (dec_false fact258) (dec_false fact257) (dec_false fact328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeContinuum.Space), inferInstance, ⟨fact205, fact207⟩, realises96⟩
-- 0011000011111100110000000010: sum(bucket-handle, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(Finite ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact341, fact342, fact343, fact347, fact348, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact362, fact364⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  Core.mk_realises 67321612 (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_false fact347) (dec_false fact348) (dec_true fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact362) (dec_false fact364)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321612 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact365, fact366⟩, realises101⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
