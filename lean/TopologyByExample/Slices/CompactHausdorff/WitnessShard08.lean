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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp1 := (OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev sp2 := (Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev sp3 := (Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)
private noncomputable abbrev sp4 := TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp6 := (ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp7 := (ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev sp8 := (ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev sp9 := OnePoint (WithDiscreteTopology ℝ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty Circle := by
  have h2 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := by
  have h4 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  exact h4
private theorem fact2 : ¬(Finite (sp2)) :=
  have _h3 : Nonempty Circle := condition0
  have _h5 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic99 _ _ _ Shared03.fact67 («conditional_rule.product-finite» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact3 : ¬(Countable (sp2)) :=
  have _h8 : Nonempty Circle := condition0
  have _h9 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic99 _ _ _ Shared03.fact55 («conditional_rule.product-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact4 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic32 _ _ _ Shared03.fact45 Shared01.fact146 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1) (h2 := h2))
private theorem fact5 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic32 _ _ _ Shared03.fact80 Shared01.fact168 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact6 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h16 : Nonempty Circle := condition0
  have _h17 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic97 _ _ _ Shared01.fact164 («conditional_rule.product-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have _h20 : Nonempty Circle := condition0
  propLogic16 _ _ Shared01.fact160 («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact8 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h23 : Nonempty Circle := condition0
  propLogic16 _ _ Shared01.fact152 («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact9 : FirstCountableTopology (sp2) :=
  propLogic32 _ _ _ Shared03.fact44 Shared01.fact145 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact10 : FrechetUrysohnSpace (sp2) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp2)))
private theorem fact11 : SequentialSpace (sp2) :=
  propLogic100 _ _ _ _ _ _ _ _ _ Shared03.fact41 Shared03.fact43 Shared03.fact44 Shared01.fact154 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact12 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic102 _ _ _ _ _ _ _ Shared03.fact41 Shared03.fact43 Shared03.fact60 Shared01.fact155 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact13 : TopologyByExample.RadialSpace (sp2) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)))
private theorem fact14 : SeqCompactSpace (sp2) :=
  propLogic32 _ _ _ Shared03.fact78 Shared01.fact167 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact15 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h38 : Nonempty Circle := condition0
  have _h39 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic106 _ _ _ Shared03.fact68 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact16 : T2Space (sp2) :=
  propLogic32 _ _ _ Shared03.fact43 Shared01.fact144 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact17 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic21 _ _ _ fact16 fact14 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)))
private theorem fact18 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h46 : Nonempty Circle := condition0
  propLogic16 _ _ Shared01.fact165 («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact19 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic160 _ _ _ _ _ _ _ _ _ Shared01.fact165 Shared03.fact79 Shared03.fact44 Shared03.fact53 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact20 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic1 _ _ _ fact16 fact19 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact21 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h53 : Nonempty Circle := condition0
  have _h54 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic98 _ _ _ Shared01.fact161 («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact22 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h57 : Nonempty Circle := condition0
  have _h58 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic99 _ _ _ Shared03.fact77 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h61 : Nonempty Circle := condition0
  have _h62 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic99 _ _ _ Shared03.fact81 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact24 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h65 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic16 _ _ Shared03.fact66 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact25 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h68 : Nonempty Circle := condition0
  have _h69 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic107 _ _ _ Shared03.fact69 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact26 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h72 : Nonempty Circle := condition0
  have _h73 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic108 _ _ _ _ _ Shared03.fact41 Shared03.fact52 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact27 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h76 : Nonempty Circle := condition0
  have _h77 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic97 _ _ _ Shared01.fact157 («conditional_rule.product-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact28 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h80 : Nonempty Circle := condition0
  have _h81 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic97 _ _ _ Shared01.fact158 («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact29 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic32 _ _ _ Shared03.fact51 Shared01.fact151 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact30 : ¬(PreconnectedSpace (sp2)) :=
  have _h86 : Nonempty Circle := condition0
  have _h87 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic97 _ _ _ Shared01.fact149 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact31 : CompactSpace (sp2) :=
  propLogic32 _ _ _ Shared03.fact41 Shared01.fact143 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact32 : ¬(Finite (sp3)) :=
  propLogic99 _ _ _ Shared03.fact67 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact33 : ¬(Countable (sp3)) :=
  propLogic99 _ _ _ Shared03.fact55 («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact34 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic101 _ _ _ Shared03.fact45 Shared01.fact146 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact35 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic101 _ _ _ Shared03.fact80 Shared01.fact168 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact36 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic97 _ _ _ Shared01.fact164 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact37 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic97 _ _ _ Shared01.fact160 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact38 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic97 _ _ _ Shared01.fact152 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact39 : FirstCountableTopology (sp3) :=
  propLogic101 _ _ _ Shared03.fact44 Shared01.fact145 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact40 : FrechetUrysohnSpace (sp3) :=
  propLogic101 _ _ _ Shared03.fact70 Shared01.fact153 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact41 : SequentialSpace (sp3) :=
  propLogic101 _ _ _ Shared03.fact59 Shared01.fact154 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact42 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic101 _ _ _ Shared03.fact60 Shared01.fact155 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact43 : TopologyByExample.RadialSpace (sp3) :=
  propLogic101 _ _ _ Shared03.fact75 Shared01.fact166 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact44 : SeqCompactSpace (sp3) :=
  propLogic101 _ _ _ Shared03.fact78 Shared01.fact167 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact45 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic106 _ _ _ Shared03.fact68 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact46 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic104 _ _ _ Shared03.fact49 Shared01.fact150 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact47 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic97 _ _ _ Shared01.fact165 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact48 : TopologyByExample.HereditarilyParacompactSpace (sp3) :=
  propLogic101 _ _ _ Shared03.fact71 Shared01.fact147 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact49 : CompletelyNormalSpace (sp3) :=
  propLogic101 _ _ _ Shared03.fact47 Shared01.fact148 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact50 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic97 _ _ _ Shared01.fact161 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact77 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact52 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact81 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact53 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic99 _ _ _ Shared03.fact66 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact54 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact69 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact55 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact41 Shared01.fact143 Shared03.fact52 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact56 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic97 _ _ _ Shared01.fact157 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact57 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic97 _ _ _ Shared01.fact158 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact58 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic101 _ _ _ Shared03.fact51 Shared01.fact151 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact59 : ¬(PreconnectedSpace (sp3)) :=
  have _h146 : Nonempty Circle := condition0
  have _h147 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space := condition1
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact60 : CompactSpace (sp3) :=
  propLogic101 _ _ _ Shared03.fact41 Shared01.fact143 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
private theorem fact61 : T2Space (sp3) :=
  propLogic101 _ _ _ Shared03.fact43 Shared01.fact144 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty (ℕ → Bool) := by
  have h154 : Nonempty (ℕ → Bool) := inferInstance
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h156 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h156
private theorem fact64 : ¬(Finite (sp5)) :=
  have _h155 : Nonempty (ℕ → Bool) := condition62
  have _h157 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic85 _ _ _ Shared02.fact105 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact65 : ¬(Countable (sp5)) :=
  have _h160 : Nonempty (ℕ → Bool) := condition62
  have _h161 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic85 _ _ _ Shared02.fact88 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact66 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h164 : Nonempty (ℕ → Bool) := condition62
  have _h165 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic79 _ _ _ Shared03.fact130 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact67 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h168 : Nonempty (ℕ → Bool) := condition62
  have _h169 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic120 _ _ _ Shared02.fact112 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact68 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h172 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic16 _ _ Shared02.fact103 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact69 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h175 : Nonempty (ℕ → Bool) := condition62
  have _h176 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic162 _ _ _ Shared02.fact104 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact70 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h179 : Nonempty (ℕ → Bool) := condition62
  have _h180 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic79 _ _ _ Shared03.fact129 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact71 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact100 Shared03.fact112 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact72 : ¬(PreconnectedSpace (sp5)) :=
  have _h185 : Nonempty (ℕ → Bool) := condition62
  have _h186 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic85 _ _ _ Shared02.fact82 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition73 : Nonempty (sp9) := by
  have h190 : Nonempty (sp9) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h190
private theorem fact74 : ¬(Finite (sp7)) :=
  have _h189 : Nonempty (ℕ → Bool) := condition62
  have _h191 : Nonempty (sp9) := condition73
  propLogic85 _ _ _ Shared02.fact105 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact75 : ¬(Countable (sp7)) :=
  have _h194 : Nonempty (ℕ → Bool) := condition62
  have _h195 : Nonempty (sp9) := condition73
  propLogic85 _ _ _ Shared02.fact88 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact76 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h198 : Nonempty (ℕ → Bool) := condition62
  have _h199 : Nonempty (sp9) := condition73
  propLogic79 _ _ _ Shared03.fact245 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact77 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h202 : Nonempty (ℕ → Bool) := condition62
  have _h203 : Nonempty (sp9) := condition73
  propLogic120 _ _ _ Shared02.fact112 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact78 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h206 : Nonempty (sp9) := condition73
  propLogic16 _ _ Shared02.fact103 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact79 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h209 : Nonempty (ℕ → Bool) := condition62
  have _h210 : Nonempty (sp9) := condition73
  propLogic162 _ _ _ Shared02.fact104 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact80 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h213 : Nonempty (ℕ → Bool) := condition62
  have _h214 : Nonempty (sp9) := condition73
  propLogic79 _ _ _ Shared00.fact92 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact81 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic80 _ _ _ Shared02.fact100 Shared03.fact242 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact82 : ¬(PreconnectedSpace (sp7)) :=
  have _h219 : Nonempty (ℕ → Bool) := condition62
  have _h220 : Nonempty (sp9) := condition73
  propLogic85 _ _ _ Shared02.fact82 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact83 : ¬(Finite (sp6)) :=
  propLogic85 _ _ _ Shared02.fact105 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact84 : ¬(Countable (sp6)) :=
  propLogic85 _ _ _ Shared02.fact88 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact85 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic79 _ _ _ Shared03.fact117 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact86 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic79 _ _ _ Shared03.fact116 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact87 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic79 _ _ _ Shared03.fact130 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact88 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic79 _ _ _ Shared03.fact143 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact89 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic79 _ _ _ Shared03.fact131 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact90 : ¬(FirstCountableTopology (sp6)) :=
  propLogic79 _ _ _ Shared03.fact142 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : FrechetUrysohnSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact108 Shared03.fact132 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact92 : SequentialSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact117 Shared03.fact133 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact93 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact251 Shared03.fact134 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact94 : TopologyByExample.RadialSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact115 Shared03.fact147 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact95 : SeqCompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact235 Shared03.fact136 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact96 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic120 _ _ _ Shared02.fact112 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact97 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic121 _ _ _ Shared02.fact83 Shared03.fact127 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact98 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic79 _ _ _ Shared03.fact146 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact99 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact114 Shared03.fact118 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact100 : CompletelyNormalSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact78 Shared03.fact119 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact101 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic79 _ _ _ Shared03.fact144 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact102 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact268 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : ZeroDimensionalSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact277 Shared03.fact122 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact104 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic85 _ _ _ Shared02.fact103 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact105 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic85 _ _ _ Shared02.fact104 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact106 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact212 Shared03.fact114 Shared03.fact145 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact107 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic79 _ _ _ Shared03.fact129 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact108 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic119 _ _ _ Shared02.fact100 Shared03.fact112 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact109 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact241 Shared03.fact113 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact110 : ¬(PreconnectedSpace (sp6)) :=
  have _h277 : Nonempty (ℕ → Bool) := condition62
  have _h278 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact111 : CompactSpace (sp6) :=
  propLogic119 _ _ _ Shared03.fact212 Shared03.fact114 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact112 : T2Space (sp6) :=
  propLogic119 _ _ _ Shared03.fact230 Shared03.fact115 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact113 : ¬(Finite (sp8)) :=
  propLogic85 _ _ _ Shared02.fact105 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact114 : ¬(Countable (sp8)) :=
  propLogic85 _ _ _ Shared02.fact88 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact115 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared03.fact206 Shared03.fact208 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact116 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic119 _ _ _ Shared03.fact273 Shared03.fact274 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact117 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic79 _ _ _ Shared03.fact245 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact118 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic79 _ _ _ Shared03.fact260 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact119 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic79 _ _ _ Shared03.fact246 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact120 : ¬(FirstCountableTopology (sp8)) :=
  propLogic79 _ _ _ Shared03.fact216 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact121 : FrechetUrysohnSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact108 Shared03.fact253 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact122 : SequentialSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact117 Shared03.fact254 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact123 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact251 Shared03.fact255 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact124 : TopologyByExample.RadialSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact115 Shared00.fact102 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact125 : SeqCompactSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact235 Shared03.fact236 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact126 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic120 _ _ _ Shared02.fact112 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact127 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic121 _ _ _ Shared02.fact83 Shared00.fact80 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact128 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic79 _ _ _ Shared03.fact217 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact129 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact114 Shared03.fact252 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact130 : CompletelyNormalSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact78 Shared00.fact75 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact131 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic79 _ _ _ Shared03.fact261 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact132 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic85 _ _ _ Shared03.fact268 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact133 : ZeroDimensionalSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact277 Shared03.fact278 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact134 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic85 _ _ _ Shared02.fact103 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact135 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic85 _ _ _ Shared02.fact104 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact136 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact212 Shared03.fact213 Shared03.fact264 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact137 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic79 _ _ _ Shared00.fact92 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact138 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic119 _ _ _ Shared02.fact100 Shared03.fact242 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact139 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact241 Shared03.fact243 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact140 : ¬(PreconnectedSpace (sp8)) :=
  have _h339 : Nonempty (ℕ → Bool) := condition62
  have _h340 : Nonempty (sp9) := condition73
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact141 : CompactSpace (sp8) :=
  propLogic119 _ _ _ Shared03.fact212 Shared03.fact213 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact142 : T2Space (sp8) :=
  propLogic119 _ _ _ Shared03.fact230 Shared03.fact231 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp9)))
private theorem fact143 : ¬(Finite (sp0)) :=
  have _h347 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h348 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic184 _ _ Shared03.fact137 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact144 : ¬(Countable (sp0)) :=
  have _h351 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h352 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic184 _ _ Shared03.fact128 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact145 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  have _h355 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h356 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic184 _ _ Shared03.fact117 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact146 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  have _h359 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h360 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic184 _ _ Shared03.fact116 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact147 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h363 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h364 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic184 _ _ Shared03.fact130 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact148 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h367 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic16 _ _ Shared03.fact143 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact149 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h370 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic16 _ _ Shared03.fact131 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact150 : ¬(FirstCountableTopology (sp0)) :=
  have _h373 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic16 _ _ Shared03.fact142 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact151 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic92 _ _ Shared03.fact113 Shared03.fact113 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact152 : FrechetUrysohnSpace (sp0) :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact153 : SequentialSpace (sp0) :=
  propLogic5 _ _ fact152 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)))
private theorem fact154 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic185 _ _ _ _ Shared03.fact114 Shared03.fact115 Shared03.fact134 Shared03.fact134 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact155 : TopologyByExample.RadialSpace (sp0) :=
  propLogic5 _ _ fact152 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact156 : SeqCompactSpace (sp0) :=
  propLogic92 _ _ Shared03.fact136 Shared03.fact136 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact157 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h388 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h389 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic186 _ _ Shared03.fact140 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact158 : T2Space (sp0) :=
  propLogic92 _ _ Shared03.fact115 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact159 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic21 _ _ _ fact158 fact156 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact160 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h396 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic16 _ _ Shared03.fact146 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact161 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic93 _ _ _ _ _ Shared03.fact114 Shared03.fact148 Shared03.fact137 Shared03.fact146 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact162 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic1 _ _ _ fact158 fact161 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact163 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h403 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h404 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic187 _ _ Shared03.fact144 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact164 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic92 _ _ Shared03.fact121 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact165 : ZeroDimensionalSpace (sp0) :=
  propLogic92 _ _ Shared03.fact122 Shared03.fact122 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact166 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h411 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic16 _ _ Shared03.fact139 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact167 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h414 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h415 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic187 _ _ Shared03.fact141 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact168 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h418 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h419 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic94 _ _ _ Shared03.fact114 Shared03.fact145 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact169 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h422 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h423 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic184 _ _ Shared03.fact129 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact170 : TopologyByExample.EberleinCompactSpace (sp0) :=
  propLogic92 _ _ Shared03.fact112 Shared03.fact112 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact171 : ¬(PreconnectedSpace (sp0)) :=
  have _h428 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  have _h429 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic184 _ _ Shared03.fact126 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact172 : CompactSpace (sp0) :=
  propLogic92 _ _ Shared03.fact114 Shared03.fact114 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact173 : ¬(Finite (sp1)) :=
  have _h434 : Nonempty (sp9) := condition73
  have _h435 : Nonempty (sp9) := condition73
  propLogic184 _ _ Shared03.fact283 («conditional_rule.product-finite» (X := (sp9)) (Y := (sp9)))
private theorem fact174 : ¬(Countable (sp1)) :=
  have _h438 : Nonempty (sp9) := condition73
  have _h439 : Nonempty (sp9) := condition73
  propLogic184 _ _ Shared00.fact83 («conditional_rule.product-countable» (X := (sp9)) (Y := (sp9)))
private theorem fact175 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h442 : Nonempty (sp9) := condition73
  have _h443 : Nonempty (sp9) := condition73
  propLogic184 _ _ Shared03.fact245 («conditional_rule.product-metrizable» (X := (sp9)) (Y := (sp9)))
private theorem fact176 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h446 : Nonempty (sp9) := condition73
  propLogic16 _ _ Shared03.fact260 («conditional_rule.product-separable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact177 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h449 : Nonempty (sp9) := condition73
  propLogic16 _ _ Shared03.fact246 («conditional_rule.product-countable-chain-condition-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact178 : ¬(FirstCountableTopology (sp1)) :=
  have _h452 : Nonempty (sp9) := condition73
  propLogic16 _ _ Shared03.fact216 («conditional_rule.product-first-countable-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact179 : SequentialSpace (sp1) :=
  propLogic5 _ _ Shared03.fact289 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp1)))
private theorem fact180 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic185 _ _ _ _ Shared03.fact213 Shared03.fact231 Shared03.fact255 Shared03.fact255 («conditional_rule.product-countable-tightness-compact-t2» (X := (sp9)) (Y := (sp9)))
private theorem fact181 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h459 : Nonempty (sp9) := condition73
  have _h460 : Nonempty (sp9) := condition73
  propLogic186 _ _ Shared00.fact96 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (sp9)) (Y := (sp9)))
private theorem fact182 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h463 : Nonempty (sp9) := condition73
  propLogic16 _ _ Shared03.fact217 («conditional_rule.product-perfectly-normal-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact183 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic1 _ _ _ Shared03.fact285 Shared03.fact284 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp1)))
private theorem fact184 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h468 : Nonempty (sp9) := condition73
  have _h469 : Nonempty (sp9) := condition73
  propLogic187 _ _ Shared03.fact261 («conditional_rule.product-hereditarily-separable-factors» (X := (sp9)) (Y := (sp9)))
private theorem fact185 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h472 : Nonempty (sp9) := condition73
  propLogic16 _ _ Shared00.fact95 («conditional_rule.product-extremally-disconnected-first-factor» (X := (sp9)) (Y := (sp9)))
private theorem fact186 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h475 : Nonempty (sp9) := condition73
  have _h476 : Nonempty (sp9) := condition73
  propLogic187 _ _ Shared00.fact97 («conditional_rule.product-f-space-factors» (X := (sp9)) (Y := (sp9)))
private theorem fact187 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h479 : Nonempty (sp9) := condition73
  have _h480 : Nonempty (sp9) := condition73
  propLogic184 _ _ Shared00.fact92 («conditional_rule.product-dyadic» (X := (sp9)) (Y := (sp9)))
private theorem fact188 : TopologyByExample.EberleinCompactSpace (sp1) :=
  propLogic92 _ _ Shared03.fact242 Shared03.fact242 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (sp9)) (Y := (sp9)))
private theorem fact189 : TotallyDisconnectedSpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact293 Shared03.fact282 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (sp9)))
private theorem fact190 : ¬(DiscreteTopology (sp9)) :=
  propLogic4 _ _ Shared03.fact292 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (sp9)))
private theorem fact191 : ¬(PreconnectedSpace (sp9)) :=
  propLogic24 _ _ _ fact189 fact190 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp9)))
private theorem fact192 : ¬(PreconnectedSpace (sp1)) :=
  have _h491 : Nonempty (sp9) := condition73
  have _h492 : Nonempty (sp9) := condition73
  propLogic184 _ _ fact191 («conditional_rule.product-connected» (X := (sp9)) (Y := (sp9)))
private theorem fact193 : ¬(SecondCountableTopology (sp4)) :=
  propLogic53 _ _ Shared03.fact124 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact194 : ¬(Finite (sp4)) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact195 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic61 _ _ Shared03.fact143 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact196 : ¬(Countable (sp4)) :=
  propLogic3 _ _ fact195 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact197 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic53 _ _ Shared03.fact130 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact198 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ Shared03.fact131 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact199 : ¬(FirstCountableTopology (sp4)) :=
  propLogic61 _ _ Shared03.fact142 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact200 : SequentialSpace (sp4) :=
  propLogic63 _ _ Shared03.fact133 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact201 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic96 _ _ _ _ Shared03.fact114 Shared03.fact115 Shared03.fact134 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact202 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h513 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic14 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact203 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic61 _ _ Shared03.fact146 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact204 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic1 _ _ _ Shared00.fact326 Shared00.fact314 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)))
private theorem fact205 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic61 _ _ Shared03.fact144 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact206 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h522 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic71 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact207 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h525 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic71 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact208 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h529 : Nonempty TopologyByExample.FortTwoToC.Space := condition63
  propLogic71 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact209 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)))
private theorem fact210 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic53 _ _ Shared03.fact137 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact211 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic53 _ _ Shared03.fact129 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact212 : TopologyByExample.EberleinCompactSpace (sp4) :=
  propLogic63 _ _ Shared03.fact112 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)))
-- 0011000111111100000000000010: product(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (¬(Finite ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact17, fact18, fact20, fact19, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  Core.mk_realises 67125132 (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_true fact9) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_true fact14) (dec_true fact15) (dec_false fact17) (dec_false fact18) (dec_false fact20) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_true fact29) (dec_false fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125132 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact31, fact16⟩, realises99⟩
-- 0011000111111100110000000010: sum(circle, first-countable-corson-non-eberlein)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(Finite ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))) := ⟨fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  Core.mk_realises 67321740 (dec_false fact32) (dec_false fact33) (dec_true fact34) (dec_true fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321740 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.FirstCountableCorsonNonEberlein.Space)), inferInstance, ⟨fact60, fact61⟩, realises102⟩
-- 0000000011111100000010000110: product(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact64, fact65, Shared02.fact223, Shared02.fact257, fact66, Shared02.fact255, Shared02.fact239, Shared02.fact244, Shared02.fact245, Shared02.fact256, Shared02.fact243, Shared02.fact253, Shared02.fact233, fact67, Shared02.fact234, Shared02.fact252, Shared02.fact246, Shared02.fact230, Shared02.fact249, Shared02.fact254, Shared02.fact261, fact68, fact69, Shared02.fact251, fact70, fact71, Shared02.fact235, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  Core.mk_realises 101728000 (dec_false fact64) (dec_false fact65) (dec_false Shared02.fact223) (dec_false Shared02.fact257) (dec_false fact66) (dec_false Shared02.fact255) (dec_false Shared02.fact239) (dec_false Shared02.fact244) (dec_true Shared02.fact245) (dec_true Shared02.fact256) (dec_true Shared02.fact243) (dec_true Shared02.fact253) (dec_true Shared02.fact233) (dec_true fact67) (dec_false Shared02.fact234) (dec_false Shared02.fact252) (dec_false Shared02.fact246) (dec_false Shared02.fact230) (dec_false Shared02.fact249) (dec_false Shared02.fact254) (dec_true Shared02.fact261) (dec_false fact68) (dec_false fact69) (dec_false Shared02.fact251) (dec_false fact70) (dec_true fact71) (dec_true Shared02.fact235) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨Shared02.fact224, Shared02.fact231⟩, realises115⟩
-- 0011000011111100000010000110: product(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(Finite ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact74, fact75, Shared03.fact209, Shared03.fact275, fact76, Shared03.fact270, Shared03.fact248, Shared03.fact257, Shared03.fact258, Shared03.fact271, Shared03.fact256, Shared03.fact267, Shared03.fact237, fact77, Shared03.fact238, Shared03.fact266, Shared03.fact259, Shared03.fact229, Shared03.fact263, Shared03.fact269, Shared03.fact279, fact78, fact79, Shared03.fact265, fact80, fact81, Shared03.fact244, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  Core.mk_realises 101728012 (dec_false fact74) (dec_false fact75) (dec_true Shared03.fact209) (dec_true Shared03.fact275) (dec_false fact76) (dec_false Shared03.fact270) (dec_false Shared03.fact248) (dec_false Shared03.fact257) (dec_true Shared03.fact258) (dec_true Shared03.fact271) (dec_true Shared03.fact256) (dec_true Shared03.fact267) (dec_true Shared03.fact237) (dec_true fact77) (dec_false Shared03.fact238) (dec_false Shared03.fact266) (dec_false Shared03.fact259) (dec_false Shared03.fact229) (dec_false Shared03.fact263) (dec_false Shared03.fact269) (dec_true Shared03.fact279) (dec_false fact78) (dec_false fact79) (dec_false Shared03.fact265) (dec_false fact80) (dec_true fact81) (dec_true Shared03.fact244) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨Shared03.fact214, Shared03.fact232⟩, realises116⟩
-- 0000000011111100110010000110: sum(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  Core.mk_realises 101924608 (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_true fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_true fact108) (dec_true fact109) (dec_false fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact111, fact112⟩, realises118⟩
-- 0011000011111100110010000110: sum(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  Core.mk_realises 101924620 (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_true fact122) (dec_true fact123) (dec_true fact124) (dec_true fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_true fact139) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact141, fact142⟩, realises119⟩
-- 0000000011111100000110000110: product(fort-two-to-c, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact152, fact153, fact154, fact155, fact156, fact157, fact159, fact160, fact162, fact161, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact151, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  Core.mk_realises 102252288 (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact152) (dec_true fact153) (dec_true fact154) (dec_true fact155) (dec_true fact156) (dec_true fact157) (dec_false fact159) (dec_false fact160) (dec_false fact162) (dec_false fact161) (dec_false fact163) (dec_true fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_true fact151) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact172, fact158⟩, realises121⟩
-- 0011000011111100000110000110: product(fort-uncountable, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact173, fact174, Shared03.fact280, Shared03.fact295, fact175, fact176, fact177, fact178, Shared03.fact289, fact179, fact180, Shared03.fact291, Shared03.fact286, fact181, Shared03.fact287, fact182, fact183, Shared03.fact284, fact184, Shared03.fact294, Shared03.fact296, fact185, fact186, Shared03.fact290, fact187, fact188, Shared03.fact288, fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  Core.mk_realises 102252300 (dec_false fact173) (dec_false fact174) (dec_true Shared03.fact280) (dec_true Shared03.fact295) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true Shared03.fact289) (dec_true fact179) (dec_true fact180) (dec_true Shared03.fact291) (dec_true Shared03.fact286) (dec_true fact181) (dec_false Shared03.fact287) (dec_false fact182) (dec_false fact183) (dec_false Shared03.fact284) (dec_false fact184) (dec_true Shared03.fact294) (dec_true Shared03.fact296) (dec_false fact185) (dec_false fact186) (dec_false Shared03.fact290) (dec_false fact187) (dec_true fact188) (dec_true Shared03.fact288) (dec_false fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨Shared03.fact281, Shared03.fact285⟩, realises122⟩
-- 0000000011111100110110000110: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) := ⟨Shared03.fact137, Shared03.fact128, Shared03.fact117, Shared03.fact116, Shared03.fact130, Shared03.fact143, Shared03.fact131, Shared03.fact142, Shared03.fact132, Shared03.fact133, Shared03.fact134, Shared03.fact147, Shared03.fact136, Shared03.fact140, Shared03.fact127, Shared03.fact146, Shared03.fact118, Shared03.fact119, Shared03.fact144, Shared03.fact121, Shared03.fact122, Shared03.fact139, Shared03.fact141, Shared03.fact145, Shared03.fact129, Shared03.fact112, Shared03.fact113, Shared03.fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  Core.mk_realises 102448896 (dec_false Shared03.fact137) (dec_false Shared03.fact128) (dec_false Shared03.fact117) (dec_false Shared03.fact116) (dec_false Shared03.fact130) (dec_false Shared03.fact143) (dec_false Shared03.fact131) (dec_false Shared03.fact142) (dec_true Shared03.fact132) (dec_true Shared03.fact133) (dec_true Shared03.fact134) (dec_true Shared03.fact147) (dec_true Shared03.fact136) (dec_true Shared03.fact140) (dec_false Shared03.fact127) (dec_false Shared03.fact146) (dec_true Shared03.fact118) (dec_true Shared03.fact119) (dec_false Shared03.fact144) (dec_true Shared03.fact121) (dec_true Shared03.fact122) (dec_false Shared03.fact139) (dec_false Shared03.fact141) (dec_false Shared03.fact145) (dec_false Shared03.fact129) (dec_true Shared03.fact112) (dec_true Shared03.fact113) (dec_false Shared03.fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, ⟨Shared03.fact114, Shared03.fact115⟩, realises123⟩
-- 0011000011111100110110000110: fort-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(Finite (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (OnePoint (WithDiscreteTopology ℝ)))) ∧ (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) := ⟨Shared03.fact283, Shared00.fact83, Shared03.fact208, Shared03.fact274, Shared03.fact245, Shared03.fact260, Shared03.fact246, Shared03.fact216, Shared03.fact253, Shared03.fact254, Shared03.fact255, Shared00.fact102, Shared03.fact236, Shared00.fact96, Shared00.fact80, Shared03.fact217, Shared03.fact252, Shared00.fact75, Shared03.fact261, Shared03.fact293, Shared03.fact278, Shared00.fact95, Shared00.fact97, Shared03.fact264, Shared00.fact92, Shared03.fact242, Shared03.fact243, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (OnePoint (WithDiscreteTopology ℝ)) = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  Core.mk_realises 102448908 (dec_false Shared03.fact283) (dec_false Shared00.fact83) (dec_true Shared03.fact208) (dec_true Shared03.fact274) (dec_false Shared03.fact245) (dec_false Shared03.fact260) (dec_false Shared03.fact246) (dec_false Shared03.fact216) (dec_true Shared03.fact253) (dec_true Shared03.fact254) (dec_true Shared03.fact255) (dec_true Shared00.fact102) (dec_true Shared03.fact236) (dec_true Shared00.fact96) (dec_false Shared00.fact80) (dec_false Shared03.fact217) (dec_true Shared03.fact252) (dec_true Shared00.fact75) (dec_false Shared03.fact261) (dec_true Shared03.fact293) (dec_true Shared03.fact278) (dec_false Shared00.fact95) (dec_false Shared00.fact97) (dec_false Shared03.fact264) (dec_false Shared00.fact92) (dec_true Shared03.fact242) (dec_true Shared03.fact243) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102448908 : Nat).testBit i.val) :=
  ⟨(OnePoint (WithDiscreteTopology ℝ)), inferInstance, ⟨Shared03.fact213, Shared03.fact231⟩, realises124⟩
-- 0000000011111100000000000111: uniform-cone(fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) := ⟨fact194, fact196, Shared00.fact306, Shared00.fact327, fact197, fact195, fact198, fact199, Shared00.fact322, fact200, fact201, Shared00.fact323, Shared00.fact325, fact202, Shared00.fact320, fact203, fact204, Shared00.fact314, fact205, fact206, fact207, fact209, fact208, fact210, fact211, fact212, Shared00.fact321, Shared00.fact316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  Core.mk_realises 234897152 (dec_false fact194) (dec_false fact196) (dec_false Shared00.fact306) (dec_false Shared00.fact327) (dec_false fact197) (dec_false fact195) (dec_false fact198) (dec_false fact199) (dec_true Shared00.fact322) (dec_true fact200) (dec_true fact201) (dec_true Shared00.fact323) (dec_true Shared00.fact325) (dec_true fact202) (dec_false Shared00.fact320) (dec_false fact203) (dec_false fact204) (dec_false Shared00.fact314) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact209) (dec_false fact208) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_true Shared00.fact321) (dec_true Shared00.fact316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨Shared00.fact308, Shared00.fact326⟩, realises170⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
