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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Torus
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
import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CoordinateCardinalities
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp1 := TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)
private noncomputable abbrev sp2 := TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)
private noncomputable abbrev sp3 := (TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp4 := (TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp5 := (TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp6 := (TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp7 := TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)
private noncomputable abbrev sp8 := (TopologyByExample.ConcentricCircles) × (Circle × Circle)
private noncomputable abbrev sp9 := (Circle) ⊕ (TopologyByExample.CompactUncountableStar)
private theorem fact0 : ¬(Finite (sp5)) :=
  propLogic100 _ _ _ Shared01.fact119 («conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact1 : ¬(Countable (sp5)) :=
  propLogic100 _ _ _ Shared01.fact113 («conditional_rule.sum-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ Shared01.fact105 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic100 _ _ _ Shared01.fact104 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic100 _ _ _ Shared01.fact133 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic100 _ _ _ Shared01.fact112 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ Shared01.fact114 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp5)) :=
  propLogic100 _ _ _ Shared01.fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic98 _ _ _ Shared01.fact292 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact9 : SequentialSpace (sp5) :=
  propLogic102 _ _ _ Shared01.fact115 Shared01.fact289 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact10 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic102 _ _ _ Shared01.fact116 Shared01.fact290 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact11 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic98 _ _ _ Shared01.fact295 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact12 : SeqCompactSpace (sp5) :=
  propLogic102 _ _ _ Shared01.fact138 Shared01.fact299 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic108 _ _ _ Shared01.fact129 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic105 _ _ _ Shared01.fact109 Shared00.fact189 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic100 _ _ _ Shared01.fact135 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared00.fact206 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic98 _ _ _ Shared00.fact180 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic100 _ _ _ Shared01.fact130 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic100 _ _ _ Shared01.fact137 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic100 _ _ _ Shared01.fact136 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic100 _ _ _ Shared01.fact123 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic100 _ _ _ Shared01.fact124 («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared01.fact102 Shared01.fact283 Shared01.fact132 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic100 _ _ _ Shared01.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared00.fact198 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared00.fact191 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := by
  have h56 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition28 : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h58 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h58
private theorem fact29 : ¬(PreconnectedSpace (sp5)) :=
  have _h57 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h59 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact30 : CompactSpace (sp5) :=
  propLogic102 _ _ _ Shared01.fact102 Shared01.fact283 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact31 : T2Space (sp5) :=
  propLogic102 _ _ _ Shared01.fact103 Shared01.fact288 («conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact32 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
private theorem fact33 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
private theorem fact34 : ¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) := TopologyByExample.CompactHausdorff.concentricCircles_not_linearlyOrderable
private theorem fact35 : ¬(Countable TopologyByExample.ConcentricCircles) :=
  propLogic15 _ _ _ _ fact32 fact33 fact34 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact36 : ¬(Finite TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty TopologyByExample.ConcentricCircles := by
  have h70 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h70
private theorem fact38 : ¬(Finite (sp6)) :=
  have _h71 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h72 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact36 («conditional_rule.product-finite» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact39 : ¬(Countable (sp6)) :=
  have _h75 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h76 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact35 («conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact40 : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.concentricCircles
private theorem fact41 : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum :=
  propLogic0 _ _ fact40 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h1 := h1))
private theorem fact42 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic31 _ _ _ fact41 Shared01.fact281 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact43 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles :=
  propLogic10 _ _ _ _ fact32 fact33 fact41 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h3 := h3))
private theorem fact44 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic31 _ _ _ fact43 Shared01.fact302 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact45 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
private theorem fact46 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact47 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic11 _ _ _ fact32 fact46 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact48 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h91 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h92 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact47 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact49 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact50 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  have _h97 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic64 _ _ fact49 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact51 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h100 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic64 _ _ fact45 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact52 : ¬(FirstCountableTopology (sp6)) :=
  have _h103 : Nonempty TopologyByExample.ConcentricCircles := condition37
  propLogic64 _ _ Shared01.fact293 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact53 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h107 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h108 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic99 _ _ _ Shared01.fact295 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact54 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact55 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
private theorem fact56 : SequentialSpace (sp6) :=
  propLogic101 _ _ _ _ _ _ _ _ _ fact32 fact33 fact55 Shared01.fact289 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact57 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact58 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact59 : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact60 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic103 _ _ _ _ _ _ _ fact32 fact33 fact59 Shared01.fact290 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact61 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact62 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic28 _ _ _ fact58 fact61 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact63 : SeqCompactSpace (sp6) :=
  propLogic31 _ _ _ fact62 Shared01.fact299 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact64 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact65 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
private theorem fact66 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact67 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles :=
  propLogic29 _ _ _ fact64 fact66 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConcentricCircles)) (h2 := h2))
private theorem fact68 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h134 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h135 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic108 _ _ _ fact67 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact69 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic24 _ _ fact60 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp6)))
private theorem fact70 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact71 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact72 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact73 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic33 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact74 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h148 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic64 _ _ fact73 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact75 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h151 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h152 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic99 _ _ _ Shared00.fact206 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact76 : ¬(CompletelyNormalSpace (sp6)) :=
  have _h155 : Nonempty TopologyByExample.ConcentricCircles := condition37
  propLogic64 _ _ Shared00.fact180 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact77 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact78 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h160 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h161 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic109 _ _ _ fact77 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact79 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) :=
  propLogic14 _ _ _ fact64 fact79 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact81 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h168 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h169 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact80 («conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact82 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact83 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact84 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic36 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact85 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h178 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h179 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact84 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact86 : ¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles) :=
  propLogic20 _ _ _ fact33 fact66 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact87 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h184 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic64 _ _ fact86 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact88 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic21 _ _ _ fact32 fact33 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact89 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact90 : ¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles) :=
  propLogic23 _ _ _ _ fact89 fact33 fact67 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact91 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h193 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h194 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic109 _ _ _ fact90 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact92 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h197 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h198 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic110 _ _ _ _ _ fact32 fact34 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact93 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h201 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h202 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact46 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact94 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h205 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h206 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic98 _ _ _ Shared00.fact198 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact95 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h209 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h210 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic98 _ _ _ Shared00.fact191 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact96 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
private theorem fact97 : ¬(PreconnectedSpace (sp6)) :=
  have _h213 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h214 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact96 («conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact98 : CompactSpace (sp6) :=
  propLogic31 _ _ _ fact32 Shared01.fact283 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact99 : T2Space (sp6) :=
  propLogic31 _ _ _ fact33 Shared01.fact288 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition100 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := by
  have h222 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  exact h222
private theorem fact101 : ¬(Finite (sp3)) :=
  have _h221 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h223 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic100 _ _ _ Shared01.fact119 («conditional_rule.product-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact102 : ¬(Countable (sp3)) :=
  have _h226 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h227 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic100 _ _ _ Shared01.fact113 («conditional_rule.product-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact103 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  have _h230 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h231 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic100 _ _ _ Shared01.fact105 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact104 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  have _h234 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h235 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic100 _ _ _ Shared01.fact104 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact105 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h238 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h239 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic100 _ _ _ Shared01.fact133 («conditional_rule.product-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact106 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h242 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic64 _ _ Shared01.fact112 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact107 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h245 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic64 _ _ Shared01.fact114 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact108 : ¬(FirstCountableTopology (sp3)) :=
  have _h248 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic64 _ _ Shared01.fact126 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact109 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic31 _ _ _ Shared01.fact101 Shared01.fact246 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact110 : FrechetUrysohnSpace (sp3) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp3)))
private theorem fact111 : SequentialSpace (sp3) :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp3)))
private theorem fact112 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic103 _ _ _ _ _ _ _ Shared01.fact102 Shared01.fact103 Shared01.fact116 Shared01.fact262 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact113 : TopologyByExample.RadialSpace (sp3) :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact114 : SeqCompactSpace (sp3) :=
  propLogic31 _ _ _ Shared01.fact138 Shared01.fact279 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact115 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h263 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h264 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic108 _ _ _ Shared01.fact129 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact116 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic24 _ _ fact112 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp3)))
private theorem fact117 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h269 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic64 _ _ Shared01.fact135 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact118 : T2Space (sp3) :=
  propLogic31 _ _ _ Shared01.fact103 Shared01.fact249 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact119 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic126 _ _ _ _ _ _ _ _ _ Shared01.fact135 Shared01.fact272 Shared01.fact260 Shared01.fact265 («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact120 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic8 _ _ _ fact118 fact119 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact121 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h278 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h279 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic109 _ _ _ Shared01.fact130 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact122 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h282 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h283 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic100 _ _ _ Shared01.fact137 («conditional_rule.product-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h286 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h287 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic100 _ _ _ Shared01.fact136 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact124 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h290 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic64 _ _ Shared01.fact123 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact125 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h293 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h294 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic109 _ _ _ Shared01.fact124 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact126 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h297 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h298 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic110 _ _ _ _ _ Shared01.fact102 Shared01.fact132 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact127 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h301 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h302 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic100 _ _ _ Shared01.fact121 («conditional_rule.product-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact128 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h305 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h306 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic98 _ _ _ Shared01.fact267 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact129 : ¬(PreconnectedSpace (sp3)) :=
  have _h309 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h310 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic98 _ _ _ Shared01.fact255 («conditional_rule.product-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact130 : CompactSpace (sp3) :=
  propLogic31 _ _ _ Shared01.fact102 Shared01.fact247 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact131 : ¬(Finite (sp4)) :=
  propLogic100 _ _ _ Shared01.fact119 («conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact132 : ¬(Countable (sp4)) :=
  propLogic100 _ _ _ Shared01.fact113 («conditional_rule.sum-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact133 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ Shared01.fact105 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact134 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic100 _ _ _ Shared01.fact104 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact135 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic100 _ _ _ Shared01.fact133 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact136 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic100 _ _ _ Shared01.fact112 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact137 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ Shared01.fact114 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact138 : ¬(FirstCountableTopology (sp4)) :=
  propLogic100 _ _ _ Shared01.fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact139 : FrechetUrysohnSpace (sp4) :=
  propLogic102 _ _ _ Shared01.fact110 Shared01.fact260 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact140 : SequentialSpace (sp4) :=
  propLogic102 _ _ _ Shared01.fact115 Shared01.fact261 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact141 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic102 _ _ _ Shared01.fact116 Shared01.fact262 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact142 : TopologyByExample.RadialSpace (sp4) :=
  propLogic102 _ _ _ Shared01.fact111 Shared01.fact278 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact143 : SeqCompactSpace (sp4) :=
  propLogic102 _ _ _ Shared01.fact138 Shared01.fact279 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact144 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic108 _ _ _ Shared01.fact129 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact145 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic105 _ _ _ Shared01.fact109 Shared01.fact256 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact146 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic100 _ _ _ Shared01.fact135 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact147 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic102 _ _ _ Shared01.fact106 Shared01.fact248 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact148 : CompletelyNormalSpace (sp4) :=
  propLogic102 _ _ _ Shared01.fact107 Shared01.fact250 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact149 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic100 _ _ _ Shared01.fact130 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact150 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic100 _ _ _ Shared01.fact137 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic100 _ _ _ Shared01.fact136 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact152 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic100 _ _ _ Shared01.fact123 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact153 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic100 _ _ _ Shared01.fact124 («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact154 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared01.fact102 Shared01.fact247 Shared01.fact132 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact155 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic100 _ _ _ Shared01.fact121 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact156 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact267 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact157 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic102 _ _ _ Shared01.fact101 Shared01.fact246 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact158 : ¬(PreconnectedSpace (sp4)) :=
  have _h369 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h370 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition100
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact159 : CompactSpace (sp4) :=
  propLogic102 _ _ _ Shared01.fact102 Shared01.fact247 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact160 : T2Space (sp4) :=
  propLogic102 _ _ _ Shared01.fact103 Shared01.fact249 («conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty Circle := by
  have h379 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty (Circle × Circle) := by
  have h380 : Nonempty Circle := condition161
  let : Nonempty Circle := h380
  have h381 : Nonempty Circle := condition161
  let : Nonempty Circle := h381
  have h378 : Nonempty (Circle × Circle) := inferInstance
  exact h378
private theorem fact163 : ¬(Finite (sp8)) :=
  have _h377 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h382 : Nonempty (Circle × Circle) := condition162
  propLogic83 _ _ _ fact36 («conditional_rule.product-finite» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact164 : ¬(Countable (sp8)) :=
  have _h385 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h386 : Nonempty (Circle × Circle) := condition162
  propLogic83 _ _ _ fact35 («conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact165 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic47 _ _ _ fact41 Shared03.fact305 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem fact166 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic47 _ _ _ fact43 Shared03.fact347 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact167 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h393 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h394 : Nonempty (Circle × Circle) := condition162
  propLogic83 _ _ _ fact47 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact168 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h397 : Nonempty (Circle × Circle) := condition162
  propLogic64 _ _ fact49 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact169 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h400 : Nonempty (Circle × Circle) := condition162
  propLogic64 _ _ fact45 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact170 : FirstCountableTopology (sp8) :=
  propLogic47 _ _ _ fact55 Shared03.fact337 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact171 : FrechetUrysohnSpace (sp8) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp8)))
private theorem fact172 : SequentialSpace (sp8) :=
  propLogic84 _ _ _ _ _ _ _ _ _ fact32 fact33 fact55 Shared03.fact339 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact173 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic80 _ _ _ _ _ _ _ fact32 fact33 fact59 Shared03.fact317 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact174 : TopologyByExample.RadialSpace (sp8) :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact175 : SeqCompactSpace (sp8) :=
  propLogic47 _ _ _ fact62 Shared03.fact342 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact176 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h415 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h416 : Nonempty (Circle × Circle) := condition162
  propLogic122 _ _ _ fact67 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact177 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic24 _ _ fact173 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp8)))
private theorem fact178 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h421 : Nonempty (Circle × Circle) := condition162
  propLogic64 _ _ fact73 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact179 : T2Space (sp8) :=
  propLogic47 _ _ _ fact33 Shared03.fact345 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact180 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic168 _ _ _ _ _ _ _ _ _ fact73 Shared03.fact344 Shared03.fact337 Shared03.fact321 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact181 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic8 _ _ _ fact179 fact180 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp8)))
private theorem fact182 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h430 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h431 : Nonempty (Circle × Circle) := condition162
  propLogic164 _ _ _ fact77 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact183 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h434 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h435 : Nonempty (Circle × Circle) := condition162
  propLogic83 _ _ _ fact80 («conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact184 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h438 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h439 : Nonempty (Circle × Circle) := condition162
  propLogic83 _ _ _ fact84 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact185 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h442 : Nonempty (Circle × Circle) := condition162
  propLogic64 _ _ fact86 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact186 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h445 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h446 : Nonempty (Circle × Circle) := condition162
  propLogic164 _ _ _ fact90 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact187 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h449 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h450 : Nonempty (Circle × Circle) := condition162
  propLogic169 _ _ _ _ _ fact32 fact34 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact188 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h453 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h454 : Nonempty (Circle × Circle) := condition162
  propLogic83 _ _ _ fact46 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact189 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.CompactHausdorff.concentricCircles_eberleinCompact
private theorem fact190 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic47 _ _ _ fact189 Shared03.fact324 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact191 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact192 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic47 _ _ _ fact191 Shared03.fact309 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact193 : ¬(PreconnectedSpace (sp8)) :=
  have _h463 : Nonempty TopologyByExample.ConcentricCircles := condition37
  have _h464 : Nonempty (Circle × Circle) := condition162
  propLogic83 _ _ _ fact96 («conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact194 : CompactSpace (sp8) :=
  propLogic47 _ _ _ fact32 Shared03.fact306 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact195 : ¬(Finite (sp9)) :=
  propLogic100 _ _ _ Shared03.fact333 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact196 : ¬(Countable (sp9)) :=
  propLogic100 _ _ _ Shared01.fact74 («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact197 : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
private theorem fact198 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic102 _ _ _ Shared03.fact304 fact197 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact199 : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
private theorem fact200 : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
private theorem fact201 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar :=
  propLogic10 _ _ _ _ fact199 fact200 fact197 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (h3 := h3))
private theorem fact202 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic102 _ _ _ Shared03.fact346 fact201 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact203 : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
private theorem fact204 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact205 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic98 _ _ _ fact204 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact206 : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
private theorem fact207 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact208 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic98 _ _ _ fact207 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact209 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ fact206 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact210 : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
private theorem fact211 : ¬(FirstCountableTopology (sp9)) :=
  propLogic98 _ _ _ fact210 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact212 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
private theorem fact213 : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar :=
  propLogic39 _ _ _ _ fact199 fact200 fact212 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact214 : FrechetUrysohnSpace (sp9) :=
  propLogic102 _ _ _ Shared03.fact314 fact213 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact215 : SequentialSpace TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact216 : SequentialSpace (sp9) :=
  propLogic102 _ _ _ Shared03.fact315 fact215 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact217 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact218 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic102 _ _ _ Shared03.fact316 fact217 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact219 : TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact220 : TopologyByExample.RadialSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact94 fact219 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact221 : CountablyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact222 : SeqCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic28 _ _ _ fact215 fact221 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact223 : SeqCompactSpace (sp9) :=
  propLogic102 _ _ _ Shared03.fact341 fact222 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact224 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic108 _ _ _ Shared03.fact334 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact225 : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
private theorem fact226 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) :=
  propLogic13 _ _ fact225 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact227 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic105 _ _ _ Shared01.fact68 fact226 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact228 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic98 _ _ _ fact203 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact229 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact90 fact212 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact230 : CompletelyNormalSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact64 fact225 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact231 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact232 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic98 _ _ _ fact231 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact233 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic100 _ _ _ Shared01.fact95 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact234 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic100 _ _ _ Shared03.fact348 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact235 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic100 _ _ _ Shared03.fact328 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact236 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic100 _ _ _ Shared03.fact335 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact237 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared03.fact300 fact199 Shared03.fact318 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact238 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar) :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact239 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic98 _ _ _ fact238 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact240 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_eberleinCompact
private theorem fact241 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic102 _ _ _ Shared03.fact307 fact240 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact242 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact243 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic102 _ _ _ Shared03.fact308 fact242 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition244 : Nonempty TopologyByExample.CompactUncountableStar := by
  have h550 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  exact h550
private theorem fact245 : ¬(PreconnectedSpace (sp9)) :=
  have _h549 : Nonempty Circle := condition161
  have _h551 : Nonempty TopologyByExample.CompactUncountableStar := condition244
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact246 : CompactSpace (sp9) :=
  propLogic102 _ _ _ Shared03.fact300 fact199 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact247 : T2Space (sp9) :=
  propLogic102 _ _ _ Shared03.fact302 fact200 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact248 : TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact249 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
private theorem fact250 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) :=
  propLogic13 _ _ fact249 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact251 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.CompactHausdorff.concentricCircles_hereditarilyParacompact
private theorem fact252 : ¬(SecondCountableTopology (sp5)) :=
  propLogic100 _ _ _ Shared01.fact118 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact253 : ¬(SecondCountableTopology (sp0)) :=
  propLogic50 _ _ fact252 («conditional_rule.uniform-cone-second-countable-reflection» (X := (sp5)))
private theorem fact254 : ¬(Finite (sp0)) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact255 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic49 _ _ fact5 («conditional_rule.uniform-cone-separable» (X := (sp5)))
private theorem fact256 : ¬(Countable (sp0)) :=
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact257 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic49 _ _ fact2 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (sp5)))
private theorem fact258 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic49 _ _ fact3 («conditional_rule.uniform-cone-weight-at-most-c» (X := (sp5)))
private theorem fact259 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic50 _ _ fact4 («conditional_rule.uniform-cone-metrizable-reflection» (X := (sp5)))
private theorem fact260 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic49 _ _ fact6 («conditional_rule.uniform-cone-countable-chain-condition» (X := (sp5)))
private theorem fact261 : ¬(FirstCountableTopology (sp0)) :=
  propLogic49 _ _ fact7 («conditional_rule.uniform-cone-first-countable» (X := (sp5)))
private theorem fact262 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic50 _ _ fact8 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (sp5)))
private theorem fact263 : SequentialSpace (sp0) :=
  propLogic46 _ _ fact9 («conditional_rule.uniform-cone-sequential» (X := (sp5)))
private theorem fact264 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic69 _ _ _ _ fact30 fact31 fact10 («conditional_rule.uniform-cone-countable-tightness» (X := (sp5)))
private theorem fact265 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic50 _ _ fact11 («conditional_rule.uniform-cone-radial-reflection» (X := (sp5)))
private theorem fact266 : SeqCompactSpace (sp0) :=
  propLogic46 _ _ fact12 («conditional_rule.uniform-cone-sequentially-compact» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty (sp5) := by
  have h593 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  let : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := h593
  have h592 : Nonempty (sp5) := inferInstance
  exact h592
private theorem fact268 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h594 : Nonempty (sp5) := condition267
  propLogic48 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (sp5)))
private theorem fact269 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic49 _ _ fact14 («conditional_rule.uniform-cone-contains-beta-nat» (X := (sp5)))
private theorem fact270 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic49 _ _ fact15 («conditional_rule.uniform-cone-perfectly-normal» (X := (sp5)))
private theorem fact271 : T2Space (sp0) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (sp5)))
private theorem fact272 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic50 _ _ fact17 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (sp5)))
private theorem fact273 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic8 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact274 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic49 _ _ fact18 («conditional_rule.uniform-cone-hereditarily-separable» (X := (sp5)))
private theorem fact275 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h609 : Nonempty (sp5) := condition267
  propLogic107 _ («conditional_rule.uniform-cone-not-scattered» (X := (sp5)))
private theorem fact276 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h612 : Nonempty (sp5) := condition267
  propLogic107 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (sp5)))
private theorem fact277 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h616 : Nonempty (sp5) := condition267
  propLogic107 _ («conditional_rule.uniform-cone-not-f-space» (X := (sp5)))
private theorem fact278 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp0)))
private theorem fact279 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic50 _ _ fact0 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (sp5)))
private theorem fact280 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic50 _ _ fact24 («conditional_rule.uniform-cone-dyadic-reflection» (X := (sp5)))
private theorem fact281 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic49 _ _ fact25 («conditional_rule.uniform-cone-eberlein-compact» (X := (sp5)))
private theorem fact282 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic49 _ _ fact26 («conditional_rule.uniform-cone-corson-compact» (X := (sp5)))
private theorem fact283 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic48 _ («conditional_rule.uniform-cone-path-connected» (X := (sp5)))
private theorem fact284 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact285 : CompactSpace (sp0) :=
  have _h632 : Nonempty (sp5) := condition267
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (sp5)))
private theorem fact286 : ¬(SecondCountableTopology (sp1)) :=
  propLogic119 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact118 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact287 : ¬(Finite (sp1)) :=
  propLogic4 _ _ fact286 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact288 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic119 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact112 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact289 : ¬(Countable (sp1)) :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact290 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic149 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact105 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact291 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic119 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact104 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact292 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic119 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact133 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact293 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic149 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact114 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact294 : ¬(FirstCountableTopology (sp1)) :=
  propLogic149 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact126 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact295 : FrechetUrysohnSpace (sp1) :=
  propLogic153 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact110 Shared02.fact159 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact296 : SequentialSpace (sp1) :=
  propLogic150 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact115 Shared02.fact160 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact297 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic153 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact116 Shared02.fact161 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact298 : TopologyByExample.RadialSpace (sp1) :=
  propLogic150 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact111 Shared02.fact181 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact299 : SeqCompactSpace (sp1) :=
  propLogic150 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact138 Shared02.fact183 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact300 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic170 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact129 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact301 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic152 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact109 Shared02.fact150 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact302 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic119 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact135 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact303 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic106 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared02.fact176 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact304 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic171 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared02.fact147 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact305 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic119 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact130 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact306 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic119 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact137 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact307 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic119 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact136 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact308 : T2Space (sp1) :=
  propLogic150 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact103 Shared02.fact166 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact309 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic119 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact140 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact310 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic14 _ _ _ fact308 fact309 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact311 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic172 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact124 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h687 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h686 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact304 h687
  exact h686
private theorem fact313 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact314 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic171 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared02.fact165 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact315 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic171 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared02.fact154 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact316 : PreconnectedSpace (sp1) :=
  propLogic153 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact108 Shared02.fact149 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact317 : CompactSpace (sp1) :=
  propLogic153 _ _ _ _ _ Shared01.fact128 Shared02.fact174 Shared01.fact102 Shared02.fact146 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact318 : T1Space TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact319 : TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar :=
  have _h703 : Nonempty TopologyByExample.CompactUncountableStar := condition244
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact320 : ¬(SecondCountableTopology TopologyByExample.CompactUncountableStar) :=
  propLogic3 _ _ fact210 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact321 : ¬(SecondCountableTopology (sp2)) :=
  propLogic119 _ _ _ _ _ fact319 Shared03.fact167 fact320 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact322 : ¬(Finite (sp2)) :=
  propLogic4 _ _ fact321 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact323 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic119 _ _ _ _ _ fact319 Shared03.fact167 fact207 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact324 : ¬(Countable (sp2)) :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact325 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic153 _ _ _ _ _ fact319 Shared03.fact167 fact197 Shared03.fact147 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact326 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic150 _ _ _ _ _ fact319 Shared03.fact167 fact201 Shared03.fact184 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact327 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic119 _ _ _ _ _ fact319 Shared03.fact167 fact204 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact328 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic149 _ _ _ _ _ fact319 Shared03.fact167 fact206 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact329 : ¬(FirstCountableTopology (sp2)) :=
  propLogic149 _ _ _ _ _ fact319 Shared03.fact167 fact210 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact330 : FrechetUrysohnSpace (sp2) :=
  propLogic153 _ _ _ _ _ fact319 Shared03.fact167 fact213 Shared03.fact158 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact331 : SequentialSpace (sp2) :=
  propLogic150 _ _ _ _ _ fact319 Shared03.fact167 fact215 Shared03.fact159 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact332 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic153 _ _ _ _ _ fact319 Shared03.fact167 fact217 Shared03.fact160 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact333 : TopologyByExample.RadialSpace (sp2) :=
  propLogic150 _ _ _ _ _ fact319 Shared03.fact167 fact219 Shared03.fact179 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact334 : SeqCompactSpace (sp2) :=
  propLogic150 _ _ _ _ _ fact319 Shared03.fact167 fact222 Shared03.fact183 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact335 : ¬(DiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact336 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) :=
  propLogic19 _ _ _ fact213 fact335 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact337 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar :=
  propLogic29 _ _ _ fact318 fact336 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactUncountableStar)) (h2 := h2))
private theorem fact338 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic170 _ _ _ _ _ fact319 Shared03.fact167 fact337 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact339 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic152 _ _ _ _ _ fact319 Shared03.fact167 fact226 Shared03.fact153 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact340 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic119 _ _ _ _ _ fact319 Shared03.fact167 fact203 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact341 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic150 _ _ _ _ _ fact319 Shared03.fact167 fact212 Shared03.fact169 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact342 : CompletelyNormalSpace (sp2) :=
  propLogic153 _ _ _ _ _ fact319 Shared03.fact167 fact225 Shared03.fact151 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact343 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic119 _ _ _ _ _ fact319 Shared03.fact167 fact231 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact344 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.locallyArcConnectedSpace
private theorem fact345 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) :=
  propLogic33 _ _ _ fact344 fact335 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact346 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic119 _ _ _ _ _ fact319 Shared03.fact167 fact345 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact347 : LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact348 : LocallyConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact349 : ¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) :=
  propLogic11 _ _ _ fact348 fact203 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact350 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic119 _ _ _ _ _ fact319 Shared03.fact167 fact349 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact351 : T2Space (sp2) :=
  propLogic150 _ _ _ _ _ fact319 Shared03.fact167 fact200 Shared03.fact164 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact352 : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.arcConnectedSpace
private theorem fact353 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact352 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact354 : PreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact355 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic11 _ _ _ fact354 fact335 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact356 : ¬(TotallySeparatedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact357 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic119 _ _ _ _ _ fact319 Shared03.fact167 fact356 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact358 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic14 _ _ _ fact351 fact357 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact359 : ¬(Finite TopologyByExample.CompactUncountableStar) :=
  propLogic4 _ _ fact320 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact360 : ¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) :=
  propLogic6 _ _ _ _ _ fact199 fact200 fact359 fact226 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (h4 := h4))
private theorem fact361 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic172 _ _ _ _ _ fact319 Shared03.fact167 fact360 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h784 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp2)) → (FirstCountableTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp2) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp2))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp2))
  have h783 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic36 (TopologyByExample.CountablyTightSpace (sp2)) (FirstCountableTopology (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact332 fact329 h784
  exact h783
private theorem fact363 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact364 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic171 _ _ _ _ _ fact319 Shared03.fact167 Shared03.fact163 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact365 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic171 _ _ _ _ _ fact319 Shared03.fact167 Shared03.fact156 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact366 : PreconnectedSpace (sp2) :=
  propLogic153 _ _ _ _ _ fact319 Shared03.fact167 fact354 Shared03.fact152 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact367 : CompactSpace (sp2) :=
  propLogic153 _ _ _ _ _ fact319 Shared03.fact167 fact199 Shared03.fact149 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact368 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact369 : ¬(SecondCountableTopology (sp7)) :=
  propLogic50 _ _ fact368 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact370 : ¬(Finite (sp7)) :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact371 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic49 _ _ fact49 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact372 : ¬(Countable (sp7)) :=
  propLogic4 _ _ fact371 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact373 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic46 _ _ fact41 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact374 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic46 _ _ fact43 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact375 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic50 _ _ fact47 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact376 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic49 _ _ fact45 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact377 : FirstCountableTopology (sp7) :=
  propLogic46 _ _ fact55 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact378 : FrechetUrysohnSpace (sp7) :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact379 : SequentialSpace (sp7) :=
  propLogic46 _ _ fact58 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact380 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic69 _ _ _ _ fact32 fact33 fact59 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact381 : TopologyByExample.RadialSpace (sp7) :=
  propLogic1 _ _ fact378 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact382 : SeqCompactSpace (sp7) :=
  propLogic46 _ _ fact62 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact383 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h826 : Nonempty TopologyByExample.ConcentricCircles := condition37
  propLogic48 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact384 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic49 _ _ fact250 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact385 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic49 _ _ fact73 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact386 : T2Space (sp7) :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact387 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic64 _ _ fact73 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact388 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic8 _ _ _ fact386 fact387 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact389 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic49 _ _ fact77 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact390 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h841 : Nonempty TopologyByExample.ConcentricCircles := condition37
  propLogic107 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact391 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h844 : Nonempty TopologyByExample.ConcentricCircles := condition37
  propLogic107 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact392 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h848 : Nonempty TopologyByExample.ConcentricCircles := condition37
  propLogic107 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact393 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp7)))
private theorem fact394 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic50 _ _ fact36 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact395 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic50 _ _ fact46 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact396 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic46 _ _ fact189 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact397 : TopologyByExample.CorsonCompactSpace (sp7) :=
  propLogic46 _ _ fact191 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact398 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic48 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact399 : PreconnectedSpace (sp7) :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact400 : CompactSpace (sp7) :=
  have _h864 : Nonempty TopologyByExample.ConcentricCircles := condition37
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact401 : ¬(Countable TopologyByExample.CompactUncountableStar) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact402 : ¬(PreirreducibleSpace TopologyByExample.CompactUncountableStar) :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact403 : ¬(ExtremallyDisconnected TopologyByExample.CompactUncountableStar) :=
  propLogic5 _ _ _ fact354 fact402 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactUncountableStar)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := by
  have h873 : (CompactSpace TopologyByExample.CompactUncountableStar) → (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) → (FirstCountableTopology TopologyByExample.CompactUncountableStar) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactUncountableStar
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.CompactUncountableStar := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
  have h872 : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := propLogic43 (CompactSpace TopologyByExample.CompactUncountableStar) (FirstCountableTopology TopologyByExample.CompactUncountableStar) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) fact199 fact212 fact210 h873
  exact h872
-- 0000000001101100000000000000: sum(compact-supercontinuum-star, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13824 : Nat).testBit i.val) :=
  Core.mk_realises 13824 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_true fact9) (dec_true fact10) (dec_false fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact30, fact31⟩, realises4⟩
-- 0011000001101100000000000000: product(concentric-circles, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact38, fact39, fact42, fact44, fact48, fact50, fact51, fact52, fact54, fact56, fact60, fact53, fact63, fact68, fact69, fact74, fact75, fact76, fact78, fact81, fact85, fact87, fact91, fact92, fact93, fact94, fact95, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13836 : Nat).testBit i.val) :=
  Core.mk_realises 13836 (dec_false fact38) (dec_false fact39) (dec_true fact42) (dec_true fact44) (dec_false fact48) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact54) (dec_true fact56) (dec_true fact60) (dec_false fact53) (dec_true fact63) (dec_true fact68) (dec_false fact69) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact78) (dec_false fact81) (dec_false fact85) (dec_false fact87) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13836 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact98, fact99⟩, realises5⟩
-- 0000000011111100000000000010: product(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact120, fact119, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact109, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67124992 : Nat).testBit i.val) :=
  Core.mk_realises 67124992 (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact110) (dec_true fact111) (dec_true fact112) (dec_true fact113) (dec_true fact114) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact120) (dec_false fact119) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact109) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67124992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact130, fact118⟩, realises97⟩
-- 0000000011111100110000000010: sum(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  Core.mk_realises 67321600 (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_true fact140) (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_true fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact159, fact160⟩, realises100⟩
-- 0011000111111100000000000110: product(concentric-circles, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (Circle × Circle)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) := ⟨fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact181, fact180, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact190, fact192, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  Core.mk_realises 100679564 (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_true fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact181) (dec_false fact180) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact190) (dec_true fact192) (dec_false fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (Circle × Circle)), inferInstance, ⟨fact194, fact179⟩, realises111⟩
-- 0011000011111100110000000110: sum(circle, compact-uncountable-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(Finite ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), @OrderTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) := ⟨fact195, fact196, fact198, fact202, fact205, fact208, fact209, fact211, fact214, fact216, fact218, fact220, fact223, fact224, fact227, fact228, fact229, fact230, fact232, fact233, fact234, fact235, fact236, fact237, fact239, fact241, fact243, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  Core.mk_realises 100876044 (dec_false fact195) (dec_false fact196) (dec_true fact198) (dec_true fact202) (dec_false fact205) (dec_false fact208) (dec_false fact209) (dec_false fact211) (dec_true fact214) (dec_true fact216) (dec_true fact218) (dec_true fact220) (dec_true fact223) (dec_true fact224) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_true fact230) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact239) (dec_true fact241) (dec_true fact243) (dec_false fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), inferInstance, ⟨fact246, fact247⟩, realises113⟩
-- 0011000111111100110000000110: concentric-circles
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(Finite TopologyByExample.ConcentricCircles)) ∧ (¬(Countable TopologyByExample.ConcentricCircles)) ∧ (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConcentricCircles) ∧ (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) ∧ (SequentialSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles) ∧ (SeqCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles) ∧ (CompletelyNormalSpace TopologyByExample.ConcentricCircles) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles) ∧ (¬(PreconnectedSpace TopologyByExample.ConcentricCircles)) := ⟨fact36, fact35, fact41, fact43, fact47, fact49, fact45, fact55, fact57, fact58, fact59, fact248, fact62, fact67, fact250, fact73, fact251, fact249, fact77, fact80, fact84, fact86, fact90, fact34, fact46, fact189, fact191, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (TopologyByExample.ConcentricCircles) = (fun i ↦ (100876172 : Nat).testBit i.val) :=
  Core.mk_realises 100876172 (dec_false fact36) (dec_false fact35) (dec_true fact41) (dec_true fact43) (dec_false fact47) (dec_false fact49) (dec_false fact45) (dec_true fact55) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_true fact248) (dec_true fact62) (dec_true fact67) (dec_false fact250) (dec_false fact73) (dec_true fact251) (dec_true fact249) (dec_false fact77) (dec_false fact80) (dec_false fact84) (dec_false fact86) (dec_false fact90) (dec_false fact34) (dec_false fact46) (dec_true fact189) (dec_true fact191) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876172 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConcentricCircles), inferInstance, ⟨fact32, fact33⟩, realises114⟩
-- 0000000001101100000000000001: uniform-cone(sum(compact-supercontinuum-star, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact254, fact256, fact257, fact258, fact259, fact255, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact268, fact269, fact270, fact273, fact272, fact274, fact275, fact276, fact278, fact277, fact279, fact280, fact281, fact282, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231552 : Nat).testBit i.val) :=
  Core.mk_realises 134231552 (dec_false fact254) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact255) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_true fact266) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact273) (dec_false fact272) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact278) (dec_false fact277) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact285, fact271⟩, realises134⟩
-- 0000000011111100000000000001: wedge(compact-supercontinuum-star, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) := ⟨fact287, fact289, fact290, fact291, fact292, fact288, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact310, fact311, fact312, fact313, fact314, fact315, fact316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  Core.mk_realises 134233856 (dec_false fact287) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact288) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), inferInstance, ⟨fact317, fact308⟩, realises140⟩
-- 0011000011111100110000000001: wedge(compact-uncountable-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) := ⟨fact322, fact324, fact325, fact326, fact327, fact323, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact338, fact339, fact340, fact341, fact342, fact343, fact346, fact350, fact358, fact361, fact362, fact363, fact364, fact365, fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  Core.mk_realises 134430476 (dec_false fact322) (dec_false fact324) (dec_true fact325) (dec_true fact326) (dec_false fact327) (dec_false fact323) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_false fact343) (dec_false fact346) (dec_false fact350) (dec_false fact358) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact367, fact351⟩, realises156⟩
-- 0011000111111100000000000111: uniform-cone(concentric-circles)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) := ⟨fact370, fact372, fact373, fact374, fact375, fact371, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact388, fact387, fact389, fact390, fact391, fact393, fact392, fact394, fact395, fact396, fact397, fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  Core.mk_realises 234897292 (dec_false fact370) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact371) (dec_false fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact388) (dec_false fact387) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact393) (dec_false fact392) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_true fact397) (dec_true fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), inferInstance, ⟨fact400, fact386⟩, realises172⟩
-- 0011000011111100110000000111: compact-uncountable-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(Finite TopologyByExample.CompactUncountableStar)) ∧ (¬(Countable TopologyByExample.CompactUncountableStar)) ∧ (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.CompactUncountableStar)) ∧ (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) ∧ (SequentialSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar) ∧ (SeqCompactSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) ∧ (CompletelyNormalSpace TopologyByExample.CompactUncountableStar) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(ExtremallyDisconnected TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar) ∧ (PreconnectedSpace TopologyByExample.CompactUncountableStar) := ⟨fact359, fact401, fact197, fact201, fact204, fact207, fact206, fact210, fact213, fact215, fact217, fact219, fact222, fact337, fact226, fact203, fact212, fact225, fact231, fact345, fact349, fact403, fact360, fact404, fact238, fact240, fact242, fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.CompactUncountableStar) = (fun i ↦ (235093772 : Nat).testBit i.val) :=
  Core.mk_realises 235093772 (dec_false fact359) (dec_false fact401) (dec_true fact197) (dec_true fact201) (dec_false fact204) (dec_false fact207) (dec_false fact206) (dec_false fact210) (dec_true fact213) (dec_true fact215) (dec_true fact217) (dec_true fact219) (dec_true fact222) (dec_true fact337) (dec_false fact226) (dec_false fact203) (dec_true fact212) (dec_true fact225) (dec_false fact231) (dec_false fact345) (dec_false fact349) (dec_false fact403) (dec_false fact360) (dec_false fact404) (dec_false fact238) (dec_true fact240) (dec_true fact242) (dec_true fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093772 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactUncountableStar), inferInstance, ⟨fact199, fact200⟩, realises174⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
