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
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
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
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.MediumCluster9MainClosures
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderedOrbitCountsPlus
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
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp2 := (TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp3 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp4 := TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private theorem fact0 : ¬(Finite (sp3)) :=
  propLogic98 _ _ _ Shared00.fact55 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact1 : ¬(Countable (sp3)) :=
  propLogic98 _ _ _ Shared00.fact46 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared00.fact40 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact3 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic98 _ _ _ Shared00.fact39 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact44 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact65 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared00.fact48 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp3)) :=
  propLogic98 _ _ _ Shared00.fact47 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact60 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact9 : ¬(SequentialSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact59 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact10 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact11 : TopologyByExample.RadialSpace (sp3) :=
  propLogic100 _ _ _ Shared00.fact64 Shared02.fact113 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact12 : SeqCompactSpace (sp3) :=
  propLogic100 _ _ _ Shared00.fact54 Shared02.fact115 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic105 _ _ _ Shared00.fact61 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic103 _ _ _ Shared00.fact42 Shared02.fact82 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact63 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact79 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact114 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic98 _ _ _ Shared00.fact57 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact58 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic104 _ _ _ _ _ Shared00.fact36 Shared02.fact78 Shared02.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact51 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact52 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic98 _ _ _ Shared00.fact45 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h56 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition28 : Nonempty TopologyByExample.Helly.Space := by
  have h58 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h58
private theorem fact29 : ¬(PreconnectedSpace (sp3)) :=
  have _h57 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  have _h59 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact30 : CompactSpace (sp3) :=
  propLogic100 _ _ _ Shared00.fact36 Shared02.fact78 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact31 : T2Space (sp3) :=
  propLogic100 _ _ _ Shared00.fact38 Shared02.fact98 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty (ℕ → Bool) := by
  have h66 : Nonempty (ℕ → Bool) := inferInstance
  exact h66
private theorem fact33 : ¬(Finite (sp6)) :=
  have _h67 : Nonempty (ℕ → Bool) := condition32
  have _h68 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic56 _ _ _ Shared03.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact34 : ¬(Countable (sp6)) :=
  have _h71 : Nonempty (ℕ → Bool) := condition32
  have _h72 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic56 _ _ _ Shared03.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact35 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  have _h75 : Nonempty (ℕ → Bool) := condition32
  have _h76 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic71 _ _ _ Shared00.fact40 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact36 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  have _h79 : Nonempty (ℕ → Bool) := condition32
  have _h80 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic71 _ _ _ Shared00.fact39 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact37 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h83 : Nonempty (ℕ → Bool) := condition32
  have _h84 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic71 _ _ _ Shared00.fact44 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact38 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  have _h87 : Nonempty (ℕ → Bool) := condition32
  propLogic40 _ _ Shared00.fact65 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact39 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h90 : Nonempty (ℕ → Bool) := condition32
  propLogic40 _ _ Shared00.fact48 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact40 : ¬(FirstCountableTopology (sp6)) :=
  have _h93 : Nonempty (ℕ → Bool) := condition32
  propLogic40 _ _ Shared00.fact47 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact41 : ¬(SequentialSpace (sp6)) :=
  have _h97 : Nonempty (ℕ → Bool) := condition32
  have _h98 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic54 _ _ _ Shared00.fact59 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact42 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp6)))
private theorem fact43 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h102 : Nonempty (ℕ → Bool) := condition32
  have _h103 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic54 _ _ _ Shared00.fact49 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact44 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic162 _ _ _ _ _ _ _ Shared03.fact127 Shared00.fact49 Shared03.fact118 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact45 : SeqCompactSpace (sp6) :=
  propLogic47 _ _ _ Shared03.fact117 Shared00.fact54 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact46 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h110 : Nonempty (ℕ → Bool) := condition32
  have _h111 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic119 _ _ _ Shared03.fact118 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact47 : T2Space (sp6) :=
  propLogic47 _ _ _ Shared03.fact128 Shared00.fact38 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact48 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic28 _ _ _ fact47 fact45 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact49 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h118 : Nonempty (ℕ → Bool) := condition32
  propLogic40 _ _ Shared00.fact63 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact50 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h121 : Nonempty (ℕ → Bool) := condition32
  have _h122 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic54 _ _ _ Shared00.fact43 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact51 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic50 _ _ _ _ _ _ _ _ _ Shared00.fact63 Shared03.fact127 Shared03.fact113 Shared03.fact103 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact52 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h127 : Nonempty (ℕ → Bool) := condition32
  have _h128 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic54 _ _ _ Shared00.fact62 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact53 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h131 : Nonempty (ℕ → Bool) := condition32
  have _h132 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact54 : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic13 _ _ Shared00.fact36 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact55 : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic34 _ _ _ _ fact54 Shared00.fact38 Shared00.fact53 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact56 : ZeroDimensionalSpace (sp6) :=
  propLogic47 _ _ _ Shared03.fact132 fact55 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact57 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h141 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic40 _ _ Shared03.fact109 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact58 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h144 : Nonempty (ℕ → Bool) := condition32
  have _h145 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic163 _ _ _ Shared03.fact110 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h148 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (CompletelyNormalSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp6))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp6))
  have h147 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic4 (CompletelyNormalSpace (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) fact51 h148
  exact h147
private theorem fact60 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h150 : Nonempty (ℕ → Bool) := condition32
  have _h151 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic71 _ _ _ Shared00.fact51 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact61 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h154 : Nonempty (ℕ → Bool) := condition32
  have _h155 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic71 _ _ _ Shared00.fact52 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact62 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h158 : Nonempty (ℕ → Bool) := condition32
  have _h159 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic71 _ _ _ Shared00.fact45 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact63 : ¬(PreconnectedSpace (sp6)) :=
  have _h162 : Nonempty (ℕ → Bool) := condition32
  have _h163 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic56 _ _ _ Shared03.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact64 : CompactSpace (sp6) :=
  propLogic47 _ _ _ Shared03.fact79 Shared00.fact36 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition65 : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h169 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h169
private theorem fact66 : ¬(Finite (sp5)) :=
  have _h168 : Nonempty (ℕ → Bool) := condition32
  have _h170 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic56 _ _ _ Shared03.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact67 : ¬(Countable (sp5)) :=
  have _h173 : Nonempty (ℕ → Bool) := condition32
  have _h174 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic56 _ _ _ Shared03.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact68 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic47 _ _ _ Shared03.fact76 Shared02.fact1 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2))
private theorem fact69 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic47 _ _ _ Shared03.fact130 Shared02.fact36 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact70 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h181 : Nonempty (ℕ → Bool) := condition32
  have _h182 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic71 _ _ _ Shared02.fact18 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact71 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact98 Shared02.fact30 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact72 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact73 : ¬(FirstCountableTopology (sp5)) :=
  have _h189 : Nonempty (ℕ → Bool) := condition32
  propLogic40 _ _ Shared02.fact26 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact74 : ¬(SequentialSpace (sp5)) :=
  have _h193 : Nonempty (ℕ → Bool) := condition32
  have _h194 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic54 _ _ _ Shared02.fact31 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact75 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp5)))
private theorem fact76 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h198 : Nonempty (ℕ → Bool) := condition32
  have _h199 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic54 _ _ _ Shared02.fact12 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact77 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h202 : Nonempty (ℕ → Bool) := condition32
  have _h203 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic54 _ _ _ Shared02.fact3 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact78 : SeqCompactSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact117 Shared02.fact32 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact79 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h208 : Nonempty (ℕ → Bool) := condition32
  have _h209 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic119 _ _ _ Shared03.fact118 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact80 : T2Space (sp5) :=
  propLogic47 _ _ _ Shared03.fact128 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact81 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic28 _ _ _ fact80 fact78 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact82 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h216 : Nonempty (ℕ → Bool) := condition32
  propLogic40 _ _ Shared02.fact17 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact83 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h219 : Nonempty (ℕ → Bool) := condition32
  have _h220 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic54 _ _ _ Shared02.fact28 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact84 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic50 _ _ _ _ _ _ _ _ _ Shared02.fact17 Shared03.fact127 Shared03.fact113 Shared03.fact103 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact85 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h225 : Nonempty (ℕ → Bool) := condition32
  have _h226 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic54 _ _ _ Shared02.fact29 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact86 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h229 : Nonempty (ℕ → Bool) := condition32
  have _h230 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact87 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
private theorem fact88 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ fact87 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact89 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic45 _ _ _ _ Shared02.fact20 fact88 Shared02.fact33 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact90 : ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ _ fact89 Shared02.fact33 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact91 : ZeroDimensionalSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact132 fact90 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact92 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h241 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic40 _ _ Shared03.fact109 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact93 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h244 : Nonempty (ℕ → Bool) := condition32
  have _h245 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic163 _ _ _ Shared03.fact110 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := by
  have h249 : (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
  have h248 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := propLogic2 (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) Shared02.fact3 h249
  exact h248
private theorem fact95 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h250 : Nonempty (ℕ → Bool) := condition32
  have _h251 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic55 _ _ _ _ _ Shared02.fact2 fact94 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact96 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h254 : Nonempty (ℕ → Bool) := condition32
  have _h255 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic71 _ _ _ Shared02.fact15 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact97 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h258 : Nonempty (ℕ → Bool) := condition32
  have _h259 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic71 _ _ _ Shared02.fact19 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact98 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h262 : Nonempty (ℕ → Bool) := condition32
  have _h263 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic71 _ _ _ Shared02.fact5 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact99 : ¬(PreconnectedSpace (sp5)) :=
  have _h266 : Nonempty (ℕ → Bool) := condition32
  have _h267 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic56 _ _ _ Shared03.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact100 : CompactSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact79 Shared02.fact2 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact101 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ Shared02.fact24 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact102 : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic38 _ _ fact101 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact103 : ¬(Finite (sp2)) :=
  propLogic98 _ _ _ fact102 («conditional_rule.sum-finite» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact104 : ¬(Countable (sp2)) :=
  propLogic98 _ _ _ Shared02.fact8 («conditional_rule.sum-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact105 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared02.fact1 Shared00.fact149 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact106 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic100 _ _ _ Shared02.fact36 Shared00.fact182 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact107 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact18 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact108 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact30 Shared00.fact165 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact109 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ Shared02.fact11 Shared00.fact166 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact110 : ¬(FirstCountableTopology (sp2)) :=
  propLogic98 _ _ _ Shared02.fact26 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact111 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact4 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact112 : ¬(SequentialSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact31 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact113 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact12 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact114 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact3 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact115 : SeqCompactSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact32 Shared00.fact170 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact116 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan :=
  propLogic22 _ _ _ Shared02.fact22 fact101 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
private theorem fact117 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact118 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic105 _ _ _ fact117 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact119 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinRajagopalan) :=
  propLogic28 _ _ _ Shared02.fact20 Shared02.fact22 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact120 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic40 _ _ fact119 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact121 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic103 _ _ _ fact120 Shared00.fact160 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact122 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact17 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact123 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact28 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact124 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic96 _ _ _ Shared00.fact151 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact125 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact29 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact126 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact14 Shared00.fact152 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact127 : ZeroDimensionalSpace (sp2) :=
  propLogic100 _ _ _ fact90 Shared00.fact183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact128 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic19 _ _ _ Shared02.fact22 fact101 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact129 : ¬(ExtremallyDisconnected TopologyByExample.FranklinRajagopalan) :=
  propLogic20 _ _ _ Shared02.fact20 fact128 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact130 : ¬(ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic40 _ _ fact129 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact131 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic98 _ _ _ fact130 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact132 : CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic37 _ _ _ _ Shared02.fact20 Shared02.fact33 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact133 : ¬(TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic144 _ _ _ _ fact132 Shared02.fact11 fact130 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h3 := h3))
private theorem fact134 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic98 _ _ _ fact133 («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact135 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared02.fact2 Shared00.fact150 fact94 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact136 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact15 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact137 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact19 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact138 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact5 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h349 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h349
private theorem fact140 : ¬(PreconnectedSpace (sp2)) :=
  have _h348 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  have _h350 : Nonempty TopologyByExample.FranklinCompact.Space := condition139
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact141 : CompactSpace (sp2) :=
  propLogic100 _ _ _ Shared02.fact2 Shared00.fact150 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact142 : T2Space (sp2) :=
  propLogic100 _ _ _ Shared02.fact34 Shared00.fact153 («conditional_rule.sum-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact143 : ¬(Finite (sp1)) :=
  propLogic56 _ _ _ Shared00.fact55 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact144 : ¬(Countable (sp1)) :=
  propLogic56 _ _ _ Shared00.fact46 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact145 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic56 _ _ _ Shared00.fact40 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact146 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic56 _ _ _ Shared00.fact39 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact147 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact44 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact148 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact65 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact149 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic56 _ _ _ Shared00.fact48 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact150 : ¬(FirstCountableTopology (sp1)) :=
  propLogic56 _ _ _ Shared00.fact47 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact151 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact60 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact152 : ¬(SequentialSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact59 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact153 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact154 : TopologyByExample.RadialSpace (sp1) :=
  propLogic118 _ _ _ Shared00.fact64 Shared01.fact278 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact155 : SeqCompactSpace (sp1) :=
  propLogic118 _ _ _ Shared00.fact54 Shared01.fact281 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact156 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic119 _ _ _ Shared00.fact61 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact157 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic120 _ _ _ Shared00.fact42 Shared01.fact275 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact158 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact63 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact159 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact160 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact271 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact161 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact162 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic118 _ _ _ Shared00.fact53 Shared01.fact280 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact163 : ZeroDimensionalSpace (sp1) :=
  propLogic118 _ _ _ fact55 Shared01.fact291 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact164 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic56 _ _ _ Shared00.fact57 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact165 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact58 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact166 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared00.fact36 Shared01.fact267 Shared01.fact277 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact167 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact51 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact168 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact52 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact169 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic56 _ _ _ Shared00.fact45 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty (OnePoint TopologyByExample.RationalSequence) := by
  have h412 : Nonempty (OnePoint TopologyByExample.RationalSequence) := inferInstance
  exact h412
private theorem fact171 : ¬(PreconnectedSpace (sp1)) :=
  have _h411 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  have _h413 : Nonempty (OnePoint TopologyByExample.RationalSequence) := condition170
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact172 : CompactSpace (sp1) :=
  propLogic118 _ _ _ Shared00.fact36 Shared01.fact267 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact173 : T2Space (sp1) :=
  propLogic118 _ _ _ Shared00.fact38 Shared01.fact284 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact174 : ¬(Finite (sp7)) :=
  propLogic56 _ _ _ Shared03.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact175 : ¬(Countable (sp7)) :=
  propLogic56 _ _ _ Shared03.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact176 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic71 _ _ _ Shared00.fact40 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact177 : ¬(TopologyByExample.WeightAtMostContinuum (sp7)) :=
  propLogic71 _ _ _ Shared00.fact39 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact178 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact44 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact179 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact65 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact180 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic71 _ _ _ Shared00.fact48 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact181 : ¬(FirstCountableTopology (sp7)) :=
  propLogic71 _ _ _ Shared00.fact47 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact182 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact60 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact183 : ¬(SequentialSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact59 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact184 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact49 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact185 : TopologyByExample.RadialSpace (sp7) :=
  propLogic118 _ _ _ Shared03.fact122 Shared00.fact64 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact186 : SeqCompactSpace (sp7) :=
  propLogic118 _ _ _ Shared03.fact117 Shared00.fact54 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact187 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic119 _ _ _ Shared03.fact118 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact188 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic120 _ _ _ Shared03.fact89 Shared00.fact42 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact189 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact63 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact190 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact191 : CompletelyNormalSpace (sp7) :=
  propLogic118 _ _ _ Shared03.fact81 Shared00.fact41 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact192 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact62 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact193 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact194 : ZeroDimensionalSpace (sp7) :=
  propLogic118 _ _ _ Shared03.fact132 fact55 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact195 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic56 _ _ _ Shared03.fact109 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact196 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact110 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h466 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)))
    have h465 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic155 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact79 Shared00.fact36 Shared03.fact80 Shared00.fact37 h466
    exact h465
private theorem fact198 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact51 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact199 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact52 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact200 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic71 _ _ _ Shared00.fact45 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact201 : ¬(PreconnectedSpace (sp7)) :=
  have _h474 : Nonempty (ℕ → Bool) := condition32
  have _h475 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact202 : CompactSpace (sp7) :=
  propLogic118 _ _ _ Shared03.fact79 Shared00.fact36 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact203 : T2Space (sp7) :=
  propLogic118 _ _ _ Shared03.fact128 Shared00.fact38 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact204 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 _ _ Shared00.fact39 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact205 : ¬(IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact206 : ¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic20 _ _ _ fact55 fact205 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact207 : ¬(SecondCountableTopology (sp4)) :=
  propLogic60 _ _ fact204 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact208 : ¬(Finite (sp4)) :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact209 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic59 _ _ Shared00.fact65 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact210 : ¬(Countable (sp4)) :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact211 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic59 _ _ Shared00.fact40 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact212 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic59 _ _ Shared00.fact39 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact213 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic60 _ _ Shared00.fact44 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact214 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic59 _ _ Shared00.fact48 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact215 : ¬(FirstCountableTopology (sp4)) :=
  propLogic59 _ _ Shared00.fact47 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact216 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic60 _ _ Shared00.fact60 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact217 : ¬(SequentialSpace (sp4)) :=
  propLogic59 _ _ Shared00.fact59 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact218 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic166 _ _ _ _ Shared00.fact36 Shared00.fact38 Shared00.fact49 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact219 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic60 _ _ Shared00.fact49 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact220 : SeqCompactSpace (sp4) :=
  propLogic48 _ _ Shared00.fact54 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact221 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h516 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic35 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact222 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic59 _ _ Shared00.fact42 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact223 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic59 _ _ Shared00.fact63 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact224 : T2Space (sp4) :=
  propLogic13 _ _ Shared00.fact38 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact225 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic40 _ _ Shared00.fact63 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact226 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic1 _ _ _ fact224 fact225 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)))
private theorem fact227 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic59 _ _ Shared00.fact62 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact228 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h531 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic61 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h534 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic61 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact230 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h538 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic61 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact231 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)))
private theorem fact232 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic60 _ _ Shared00.fact55 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact233 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic60 _ _ Shared00.fact51 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact234 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic59 _ _ Shared00.fact52 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact235 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic59 _ _ Shared00.fact45 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact236 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic35 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact237 : PreconnectedSpace (sp4) :=
  propLogic5 _ _ fact236 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact238 : CompactSpace (sp4) :=
  have _h554 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition27
  propLogic13 _ _ Shared00.fact36 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition239 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := by
  have h558 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  exact h558
private theorem fact240 : ¬(Finite (sp0)) :=
  have _h557 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h559 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic98 _ _ _ Shared02.fact104 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact241 : ¬(Countable (sp0)) :=
  have _h562 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h563 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic98 _ _ _ Shared02.fact88 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact242 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum :=
  propLogic48 _ _ Shared02.fact1 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact243 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic23 _ _ _ Shared02.fact77 fact242 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (h1 := h1) (h2 := h2))
private theorem fact244 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic48 _ _ Shared02.fact36 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact245 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic23 _ _ _ Shared02.fact117 fact244 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact246 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h574 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h575 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic98 _ _ _ Shared02.fact85 («conditional_rule.product-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact247 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic48 _ _ Shared02.fact30 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact248 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic23 _ _ _ Shared02.fact83 fact247 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact249 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact248 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp0)))
private theorem fact250 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic59 _ _ Shared02.fact26 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact251 : ¬(FirstCountableTopology (sp0)) :=
  have _h586 : Nonempty TopologyByExample.Helly.Space := condition28
  propLogic40 _ _ fact250 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact252 : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic59 _ _ Shared02.fact31 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact253 : ¬(SequentialSpace (sp0)) :=
  have _h592 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h593 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic97 _ _ _ fact252 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact254 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)))
private theorem fact255 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic166 _ _ _ _ Shared02.fact2 Shared02.fact34 Shared02.fact12 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact256 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  have _h599 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h600 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic97 _ _ _ fact255 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact257 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic60 _ _ Shared02.fact12 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact258 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h605 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h606 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic97 _ _ _ fact257 («conditional_rule.product-radial-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact259 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic48 _ _ Shared02.fact32 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact260 : SeqCompactSpace (sp0) :=
  propLogic23 _ _ _ Shared02.fact115 fact259 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact261 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h613 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h614 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic105 _ _ _ Shared02.fact110 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact262 : T2Space (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic13 _ _ Shared02.fact34 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact263 : T2Space (sp0) :=
  propLogic23 _ _ _ Shared02.fact98 fact262 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact264 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic28 _ _ _ fact263 fact260 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact265 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h623 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic40 _ _ Shared02.fact84 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact266 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h626 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h627 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic106 _ _ _ Shared02.fact111 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact267 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h630 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic40 _ _ Shared02.fact79 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact268 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h633 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h634 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic106 _ _ _ Shared02.fact102 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact269 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h637 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h638 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic98 _ _ _ Shared02.fact114 («conditional_rule.product-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact270 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h641 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h642 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic98 _ _ _ Shared02.fact118 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact271 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h645 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic40 _ _ Shared02.fact101 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact272 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h648 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h649 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic106 _ _ _ Shared02.fact105 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact273 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h652 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h653 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic107 _ _ _ _ _ Shared02.fact78 Shared02.fact112 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact274 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h656 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h657 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic98 _ _ _ Shared02.fact96 («conditional_rule.product-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact275 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h660 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h661 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic98 _ _ _ Shared02.fact97 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact276 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h664 : Nonempty TopologyByExample.Helly.Space := condition28
  have _h665 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := condition239
  propLogic98 _ _ _ Shared02.fact86 («conditional_rule.product-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact277 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic35 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact278 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic5 _ _ fact277 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact279 : PreconnectedSpace (sp0) :=
  propLogic23 _ _ _ Shared02.fact81 fact278 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact280 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  have _h675 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition65
  propLogic13 _ _ Shared02.fact2 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact281 : CompactSpace (sp0) :=
  propLogic23 _ _ _ Shared02.fact78 fact280 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact282 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
private theorem fact283 : ¬(Finite TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact284 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_hasCountableDispersionSet
private theorem fact285 : ¬(Countable TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact286 : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
private theorem fact287 : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
private theorem fact288 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
private theorem fact289 : ¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) :=
  propLogic14 _ _ _ _ fact286 fact287 fact288 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h3 := h3))
private theorem fact290 : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact291 : ¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic6 _ _ _ _ fact286 fact290 fact289 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact292 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact293 : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
private theorem fact294 : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
private theorem fact295 : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h693 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h690 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogic144 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) fact293 fact294 fact295 h693
  exact h690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h696 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h695 : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic13 (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) fact294 h696
    exact h695
private theorem fact298 : ¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic24 _ _ _ _ _ fact286 fact287 fact297 fact289 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h4 := h4))
private theorem fact299 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_countablyTightSpace
private theorem fact300 : ¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic4 _ _ fact299 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact301 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact302 : CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic13 _ _ fact286 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h705 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h702 : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic27 (CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) fact294 fact302 h705
    exact h702
private theorem fact304 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h708 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h707 : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic5 (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) fact294 h708
    exact h707
private theorem fact306 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic15 _ _ fact305 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact307 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 _ _ _ fact302 fact291 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact308 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic68 _ _ _ _ fact286 fact287 fact301 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact309 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic4 _ _ fact299 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact310 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_totallyPathDisconnectedSpace
private theorem fact311 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact312 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic11 _ _ _ fact290 fact311 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h722 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h721 : LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic27 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) fact294 fact293 h722
    exact h721
private theorem fact314 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_pathPreconnectedSpace
private theorem fact315 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic64 _ _ _ fact293 fact314 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact316 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 _ _ _ fact313 fact315 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact317 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact318 : ¬(ExtremallyDisconnected TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic20 _ _ _ fact287 fact317 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact319 : TopologyByExample.RealcompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic53 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact320 : CompletelyRegularSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic5 _ _ fact319 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact321 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic31 _ _ _ _ fact320 fact287 fact304 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact322 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact323 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact324 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
-- 0000000000011100000000000000: sum(closed-ordinal-c-plus, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact30, fact31⟩, realises7⟩
-- 0000000000001100000010000000: product(cantor-set, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact42, fact41, fact43, fact44, fact45, fact46, fact48, fact49, fact50, fact51, fact52, fact53, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  Core.mk_realises 1060864 (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact42) (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_true fact45) (dec_true fact46) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact64, fact47⟩, realises29⟩
-- 0011011000001100000010000000: product(cantor-set, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact75, fact74, fact76, fact77, fact78, fact79, fact81, fact82, fact83, fact84, fact85, fact86, fact91, fact92, fact93, fact95, fact96, fact97, fact98, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  Core.mk_realises 1060972 (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_true fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_false fact73) (dec_false fact75) (dec_false fact74) (dec_false fact76) (dec_false fact77) (dec_true fact78) (dec_true fact79) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact100, fact80⟩, realises32⟩
-- 0011011000001100000110000000: sum(compact-franklin-rajagopalan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(Finite ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact118, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact131, fact134, fact135, fact136, fact137, fact138, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  Core.mk_realises 1585260 (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_true fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_true fact118) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_true fact127) (dec_false fact131) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact141, fact142⟩, realises62⟩
-- 0000000000011100000110000000: sum(closed-ordinal-c-plus, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  Core.mk_realises 1587200 (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_true fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact172, fact173⟩, realises66⟩
-- 0000000000011100010010010000: sum(cantor-set, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (9582592 : Nat).testBit i.val) :=
  Core.mk_realises 9582592 (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_true fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582592 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact202, fact203⟩, realises86⟩
-- 0000000000011100010110010000: closed-ordinal-c-plus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space)) := ⟨Shared00.fact55, Shared00.fact46, Shared00.fact40, Shared00.fact39, Shared00.fact44, Shared00.fact65, Shared00.fact48, Shared00.fact47, Shared00.fact60, Shared00.fact59, Shared00.fact49, Shared00.fact64, Shared00.fact54, Shared00.fact61, Shared00.fact42, Shared00.fact63, Shared00.fact43, Shared00.fact41, Shared00.fact62, Shared00.fact53, fact55, Shared00.fact57, Shared00.fact58, Shared00.fact37, Shared00.fact51, Shared00.fact52, Shared00.fact45, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow (TopologyByExample.ClosedOrdinalCPlus.Space) = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  Core.mk_realises 10106880 (dec_false Shared00.fact55) (dec_false Shared00.fact46) (dec_false Shared00.fact40) (dec_false Shared00.fact39) (dec_false Shared00.fact44) (dec_false Shared00.fact65) (dec_false Shared00.fact48) (dec_false Shared00.fact47) (dec_false Shared00.fact60) (dec_false Shared00.fact59) (dec_false Shared00.fact49) (dec_true Shared00.fact64) (dec_true Shared00.fact54) (dec_true Shared00.fact61) (dec_false Shared00.fact42) (dec_false Shared00.fact63) (dec_false Shared00.fact43) (dec_true Shared00.fact41) (dec_false Shared00.fact62) (dec_true Shared00.fact53) (dec_true fact55) (dec_false Shared00.fact57) (dec_false Shared00.fact58) (dec_true Shared00.fact37) (dec_false Shared00.fact51) (dec_false Shared00.fact52) (dec_false Shared00.fact45) (dec_false fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedOrdinalCPlus.Space), inferInstance, ⟨Shared00.fact36, Shared00.fact38⟩, realises91⟩
-- 0000000000001100000000000001: uniform-cone(closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) := ⟨fact208, fact210, fact211, fact212, fact213, fact209, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact226, fact225, fact227, fact228, fact229, fact231, fact230, fact232, fact233, fact234, fact235, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (134230016 : Nat).testBit i.val) :=
  Core.mk_realises 134230016 (dec_false fact208) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact209) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_false fact226) (dec_false fact225) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact231) (dec_false fact230) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact238, fact224⟩, realises130⟩
-- 0011011000001100000000000001: product(helly-space, uniform-cone(compact-franklin-rajagopalan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (∀ S : Set (Set ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), @OrderTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (PreconnectedSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact240, fact241, fact243, fact245, fact246, fact248, fact249, fact251, fact254, fact253, fact256, fact258, fact260, fact261, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  Core.mk_realises 134230124 (dec_false fact240) (dec_false fact241) (dec_true fact243) (dec_true fact245) (dec_false fact246) (dec_true fact248) (dec_true fact249) (dec_false fact251) (dec_false fact254) (dec_false fact253) (dec_false fact256) (dec_false fact258) (dec_true fact260) (dec_true fact261) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), inferInstance, ⟨fact281, fact263⟩, realises133⟩
-- 0000000000011100010000010001: closed-long-ray-c-plus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(Finite TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(Countable TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := ⟨fact283, fact285, fact289, fact288, fact292, fact296, fact298, fact291, fact301, fact300, fact299, fact297, fact303, fact304, fact306, fact307, fact308, fact305, fact309, fact312, fact316, fact318, fact321, fact294, fact322, fact324, fact323, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedLongRayCPlus.Space) = (fun i ↦ (142751744 : Nat).testBit i.val) :=
  Core.mk_realises 142751744 (dec_false fact283) (dec_false fact285) (dec_false fact289) (dec_false fact288) (dec_false fact292) (dec_false fact296) (dec_false fact298) (dec_false fact291) (dec_false fact301) (dec_false fact300) (dec_false fact299) (dec_true fact297) (dec_true fact303) (dec_true fact304) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact305) (dec_false fact309) (dec_false fact312) (dec_false fact316) (dec_false fact318) (dec_false fact321) (dec_true fact294) (dec_false fact322) (dec_false fact324) (dec_false fact323) (dec_true fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedLongRayCPlus.Space), inferInstance, ⟨fact286, fact287⟩, realises161⟩
-- 0000000011111100110000000111: compact-supercontinuum-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(Finite TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(Countable TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) := ⟨Shared00.fact88, Shared00.fact77, Shared00.fact71, Shared00.fact70, Shared00.fact107, Shared00.fact103, Shared00.fact79, Shared00.fact91, Shared00.fact78, Shared00.fact80, Shared00.fact81, Shared00.fact102, Shared00.fact110, Shared00.fact101, Shared00.fact75, Shared00.fact108, Shared00.fact72, Shared00.fact73, Shared00.fact104, Shared00.fact109, Shared00.fact111, Shared00.fact86, Shared00.fact89, Shared00.fact106, Shared00.fact83, Shared00.fact66, Shared00.fact67, Shared00.fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (TopologyByExample.CompactSupercontinuumStar.Space) = (fun i ↦ (235093760 : Nat).testBit i.val) :=
  Core.mk_realises 235093760 (dec_false Shared00.fact88) (dec_false Shared00.fact77) (dec_false Shared00.fact71) (dec_false Shared00.fact70) (dec_false Shared00.fact107) (dec_false Shared00.fact103) (dec_false Shared00.fact79) (dec_false Shared00.fact91) (dec_true Shared00.fact78) (dec_true Shared00.fact80) (dec_true Shared00.fact81) (dec_true Shared00.fact102) (dec_true Shared00.fact110) (dec_true Shared00.fact101) (dec_false Shared00.fact75) (dec_false Shared00.fact108) (dec_true Shared00.fact72) (dec_true Shared00.fact73) (dec_false Shared00.fact104) (dec_false Shared00.fact109) (dec_false Shared00.fact111) (dec_false Shared00.fact86) (dec_false Shared00.fact89) (dec_false Shared00.fact106) (dec_false Shared00.fact83) (dec_true Shared00.fact66) (dec_true Shared00.fact67) (dec_true Shared00.fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactSupercontinuumStar.Space), inferInstance, ⟨Shared00.fact68, Shared00.fact69⟩, realises173⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
