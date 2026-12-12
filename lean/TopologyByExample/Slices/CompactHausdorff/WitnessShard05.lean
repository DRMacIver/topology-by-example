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
  propLogic100 _ _ _ Shared03.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact1 : ¬(Countable (sp5)) :=
  propLogic100 _ _ _ Shared03.fact211 («conditional_rule.sum-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ Shared03.fact206 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic100 _ _ _ Shared03.fact205 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact234 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact230 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ Shared03.fact213 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp5)) :=
  propLogic100 _ _ _ Shared03.fact225 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic98 _ _ _ Shared02.fact305 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact9 : SequentialSpace (sp5) :=
  propLogic102 _ _ _ Shared03.fact214 Shared02.fact302 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact10 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic102 _ _ _ Shared03.fact215 Shared02.fact303 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact11 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic98 _ _ _ Shared02.fact308 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact12 : SeqCompactSpace (sp5) :=
  propLogic102 _ _ _ Shared03.fact239 Shared02.fact312 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic107 _ _ _ Shared03.fact228 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic105 _ _ _ Shared03.fact210 Shared00.fact143 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact236 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared00.fact160 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic98 _ _ _ Shared00.fact134 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact231 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact238 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact237 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic100 _ _ _ Shared03.fact222 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact223 («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ Shared03.fact203 Shared02.fact296 Shared03.fact233 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic100 _ _ _ Shared03.fact220 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared00.fact152 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic98 _ _ _ Shared00.fact145 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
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
  propLogic92 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact30 : CompactSpace (sp5) :=
  propLogic102 _ _ _ Shared03.fact203 Shared02.fact296 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact31 : T2Space (sp5) :=
  propLogic102 _ _ _ Shared03.fact204 Shared02.fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact32 : ¬(Finite TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ Shared01.fact64 («conditional_rule.alexandroff-duplicate-finite» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty TopologyByExample.ConcentricCircles := by
  have h68 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h68
private theorem fact34 : ¬(Finite (sp6)) :=
  have _h69 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h70 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact32 («conditional_rule.product-finite» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact35 : ¬(Countable TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ Shared01.fact52 («conditional_rule.alexandroff-duplicate-countable» (X := (Circle)))
private theorem fact36 : ¬(Countable (sp6)) :=
  have _h75 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h76 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact35 («conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact37 : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.concentricCircles
private theorem fact38 : Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum :=
  propLogic0 _ _ fact37 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h1 := h1))
private theorem fact39 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic24 _ _ _ fact38 Shared02.fact294 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact40 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
private theorem fact41 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles :=
  propLogic27 _ _ _ fact40 fact38 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)) (h2 := h2))
private theorem fact42 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic24 _ _ _ fact41 Shared02.fact315 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact43 : SigmaCompactSpace Circle :=
  propLogic2 _ _ Shared01.fact38 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
private theorem fact44 : LindelofSpace Circle :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Circle)))
private theorem fact45 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact44 («conditional_rule.alexandroff-duplicate-lindelof» (X := (Circle)))
private theorem fact46 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic8 _ _ fact46 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact48 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic18 _ _ _ fact45 fact47 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact49 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h97 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h98 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact48 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact50 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  have _h101 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic10 _ _ fact47 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact51 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h104 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic10 _ _ fact46 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact52 : ¬(FirstCountableTopology (sp6)) :=
  have _h107 : Nonempty TopologyByExample.ConcentricCircles := condition33
  propLogic10 _ _ Shared02.fact306 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact53 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h111 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h112 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic99 _ _ _ Shared02.fact308 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact54 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic9 _ _ fact53 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact55 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
private theorem fact56 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
private theorem fact57 : SequentialSpace (sp6) :=
  propLogic101 _ _ _ _ _ _ _ _ _ fact55 fact56 fact40 Shared02.fact302 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact58 : TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ Shared01.fact57 («conditional_rule.alexandroff-duplicate-countable-tightness» (X := (Circle)))
private theorem fact59 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic103 _ _ _ _ _ _ _ fact55 fact56 fact58 Shared02.fact303 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact60 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ Shared01.fact75 («conditional_rule.alexandroff-duplicate-sequentially-compact» (X := (Circle)))
private theorem fact61 : SeqCompactSpace (sp6) :=
  propLogic24 _ _ _ fact60 Shared02.fact312 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact62 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ Shared01.fact65 («conditional_rule.alexandroff-duplicate-has-nontrivial-convergent-sequence» (X := (Circle)))
private theorem fact63 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h128 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h129 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic107 _ _ _ fact62 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact64 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic41 _ _ fact59 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp6)))
private theorem fact65 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic8 _ _ fact46 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact66 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic26 _ _ _ fact45 fact65 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact67 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h138 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic10 _ _ fact66 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact68 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h141 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h142 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic99 _ _ _ Shared00.fact160 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact69 : ¬(CompletelyNormalSpace (sp6)) :=
  have _h145 : Nonempty TopologyByExample.ConcentricCircles := condition33
  propLogic10 _ _ Shared00.fact134 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact70 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic9 _ _ fact47 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact71 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h150 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h151 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic108 _ _ _ fact70 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact72 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ Shared01.fact74 («conditional_rule.alexandroff-duplicate-scattered» (X := (Circle)))
private theorem fact73 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h156 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h157 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact72 («conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact74 : T0Space Circle :=
  propLogic27 _ _ _ Shared01.fact54 Shared01.fact51 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
private theorem fact75 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact74 («conditional_rule.alexandroff-duplicate-t0» (X := (Circle)))
private theorem fact76 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ Shared01.fact62 («conditional_rule.alexandroff-duplicate-totally-separated» (X := (Circle)))
private theorem fact77 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic30 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact78 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h168 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h169 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact77 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact79 : ¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles) :=
  propLogic15 _ _ _ fact56 fact76 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact80 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h174 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic10 _ _ fact79 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact81 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ Shared01.fact45 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (Circle)))
private theorem fact82 : ¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles) :=
  propLogic51 _ _ _ _ fact81 fact56 fact62 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact83 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h181 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h182 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic108 _ _ _ fact82 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact84 : ¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) := TopologyByExample.CompactHausdorff.concentricCircles_not_linearlyOrderable
private theorem fact85 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h185 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h186 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic109 _ _ _ _ _ fact55 fact84 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact86 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic8 _ _ fact46 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact87 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h191 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h192 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact86 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact88 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h195 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h196 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic98 _ _ _ Shared00.fact152 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact89 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h199 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h200 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic98 _ _ _ Shared00.fact145 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact90 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
private theorem fact91 : ¬(PreconnectedSpace (sp6)) :=
  have _h203 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h204 : Nonempty TopologyByExample.FranklinCompact.Space := condition28
  propLogic100 _ _ _ fact90 («conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact92 : CompactSpace (sp6) :=
  propLogic24 _ _ _ fact55 Shared02.fact296 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact93 : T2Space (sp6) :=
  propLogic24 _ _ _ fact56 Shared02.fact301 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := by
  have h212 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  exact h212
private theorem fact95 : ¬(Finite (sp3)) :=
  have _h211 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h213 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic100 _ _ _ Shared03.fact218 («conditional_rule.product-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact96 : ¬(Countable (sp3)) :=
  have _h216 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h217 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic100 _ _ _ Shared03.fact211 («conditional_rule.product-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact97 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  have _h220 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h221 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic100 _ _ _ Shared03.fact206 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact98 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  have _h224 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h225 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic100 _ _ _ Shared03.fact205 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h228 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h229 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic100 _ _ _ Shared03.fact234 («conditional_rule.product-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact100 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h232 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic10 _ _ Shared03.fact230 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact101 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h235 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic10 _ _ Shared03.fact213 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact102 : ¬(FirstCountableTopology (sp3)) :=
  have _h238 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic10 _ _ Shared03.fact225 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact103 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic24 _ _ _ Shared03.fact202 Shared03.fact268 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact104 : FrechetUrysohnSpace (sp3) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp3)))
private theorem fact105 : SequentialSpace (sp3) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp3)))
private theorem fact106 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic103 _ _ _ _ _ _ _ Shared03.fact203 Shared03.fact204 Shared03.fact215 Shared03.fact284 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact107 : TopologyByExample.RadialSpace (sp3) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact108 : SeqCompactSpace (sp3) :=
  propLogic24 _ _ _ Shared03.fact239 Shared03.fact301 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact109 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h253 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h254 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic107 _ _ _ Shared03.fact228 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact110 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic41 _ _ fact106 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp3)))
private theorem fact111 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h259 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic10 _ _ Shared03.fact236 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact112 : T2Space (sp3) :=
  propLogic24 _ _ _ Shared03.fact204 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact113 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic125 _ _ _ _ _ _ _ _ _ Shared03.fact236 Shared03.fact294 Shared03.fact282 Shared03.fact287 («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact114 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic29 _ _ _ fact112 fact113 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact115 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h268 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h269 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic108 _ _ _ Shared03.fact231 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact116 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h272 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h273 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic100 _ _ _ Shared03.fact238 («conditional_rule.product-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h276 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h277 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic100 _ _ _ Shared03.fact237 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact118 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h280 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic10 _ _ Shared03.fact222 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact119 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h283 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h284 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic108 _ _ _ Shared03.fact223 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact120 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h287 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h288 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic109 _ _ _ _ _ Shared03.fact203 Shared03.fact233 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact121 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h291 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h292 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic100 _ _ _ Shared03.fact220 («conditional_rule.product-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact122 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h295 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h296 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic98 _ _ _ Shared03.fact289 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact123 : ¬(PreconnectedSpace (sp3)) :=
  have _h299 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h300 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic98 _ _ _ Shared03.fact277 («conditional_rule.product-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact124 : CompactSpace (sp3) :=
  propLogic24 _ _ _ Shared03.fact203 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact125 : ¬(Finite (sp4)) :=
  propLogic100 _ _ _ Shared03.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact126 : ¬(Countable (sp4)) :=
  propLogic100 _ _ _ Shared03.fact211 («conditional_rule.sum-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact127 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ Shared03.fact206 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact128 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic100 _ _ _ Shared03.fact205 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact129 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact234 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact130 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact230 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact131 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ Shared03.fact213 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact132 : ¬(FirstCountableTopology (sp4)) :=
  propLogic100 _ _ _ Shared03.fact225 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact133 : FrechetUrysohnSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact212 Shared03.fact282 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact134 : SequentialSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact214 Shared03.fact283 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact135 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact215 Shared03.fact284 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact136 : TopologyByExample.RadialSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact229 Shared03.fact300 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact137 : SeqCompactSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact239 Shared03.fact301 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact138 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic107 _ _ _ Shared03.fact228 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact139 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic105 _ _ _ Shared03.fact210 Shared03.fact278 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact140 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact236 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact141 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact207 Shared03.fact270 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact142 : CompletelyNormalSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact208 Shared03.fact272 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact143 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact231 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact144 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact238 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact237 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact146 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic100 _ _ _ Shared03.fact222 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact147 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact223 («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact148 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ Shared03.fact203 Shared03.fact269 Shared03.fact233 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact149 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic100 _ _ _ Shared03.fact220 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact150 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared03.fact289 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact151 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact202 Shared03.fact268 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact152 : ¬(PreconnectedSpace (sp4)) :=
  have _h359 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  have _h360 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition94
  propLogic92 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact153 : CompactSpace (sp4) :=
  propLogic102 _ _ _ Shared03.fact203 Shared03.fact269 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact154 : T2Space (sp4) :=
  propLogic102 _ _ _ Shared03.fact204 Shared03.fact271 («conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition155 : Nonempty Circle := by
  have h369 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition156 : Nonempty (Circle × Circle) := by
  have h370 : Nonempty Circle := condition155
  let : Nonempty Circle := h370
  have h371 : Nonempty Circle := condition155
  let : Nonempty Circle := h371
  have h368 : Nonempty (Circle × Circle) := inferInstance
  exact h368
private theorem fact157 : ¬(Finite (sp8)) :=
  have _h367 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h372 : Nonempty (Circle × Circle) := condition156
  propLogic44 _ _ _ fact32 («conditional_rule.product-finite» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact158 : ¬(Countable (sp8)) :=
  have _h375 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h376 : Nonempty (Circle × Circle) := condition156
  propLogic44 _ _ _ fact35 («conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact159 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic37 _ _ _ fact38 Shared00.fact287 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem fact160 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic37 _ _ _ fact41 Shared00.fact328 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact161 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h383 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h384 : Nonempty (Circle × Circle) := condition156
  propLogic44 _ _ _ fact48 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact162 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h387 : Nonempty (Circle × Circle) := condition156
  propLogic10 _ _ fact47 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact163 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h390 : Nonempty (Circle × Circle) := condition156
  propLogic10 _ _ fact46 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact164 : FirstCountableTopology (sp8) :=
  propLogic37 _ _ _ fact40 Shared00.fact317 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact165 : FrechetUrysohnSpace (sp8) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp8)))
private theorem fact166 : SequentialSpace (sp8) :=
  propLogic45 _ _ _ _ _ _ _ _ _ fact55 fact56 fact40 Shared00.fact319 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact167 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic40 _ _ _ _ _ _ _ fact55 fact56 fact58 Shared00.fact298 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact168 : TopologyByExample.RadialSpace (sp8) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact169 : SeqCompactSpace (sp8) :=
  propLogic37 _ _ _ fact60 Shared00.fact322 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact170 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h405 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h406 : Nonempty (Circle × Circle) := condition156
  propLogic121 _ _ _ fact62 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact171 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic41 _ _ fact167 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp8)))
private theorem fact172 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h411 : Nonempty (Circle × Circle) := condition156
  propLogic10 _ _ fact66 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact173 : T2Space (sp8) :=
  propLogic37 _ _ _ fact56 Shared00.fact325 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact174 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic172 _ _ _ _ _ _ _ _ _ fact66 Shared00.fact324 Shared00.fact317 Shared00.fact302 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact175 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic29 _ _ _ fact173 fact174 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp8)))
private theorem fact176 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h420 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h421 : Nonempty (Circle × Circle) := condition156
  propLogic167 _ _ _ fact70 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact177 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h424 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h425 : Nonempty (Circle × Circle) := condition156
  propLogic44 _ _ _ fact72 («conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact178 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h428 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h429 : Nonempty (Circle × Circle) := condition156
  propLogic44 _ _ _ fact77 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact179 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h432 : Nonempty (Circle × Circle) := condition156
  propLogic10 _ _ fact79 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact180 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h435 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h436 : Nonempty (Circle × Circle) := condition156
  propLogic167 _ _ _ fact82 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact181 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h439 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h440 : Nonempty (Circle × Circle) := condition156
  propLogic173 _ _ _ _ _ fact55 fact84 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact182 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h443 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h444 : Nonempty (Circle × Circle) := condition156
  propLogic44 _ _ _ fact86 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact183 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.CompactHausdorff.concentricCircles_eberleinCompact
private theorem fact184 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic37 _ _ _ fact183 Shared00.fact305 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact185 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact186 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic37 _ _ _ fact185 Shared00.fact291 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact187 : ¬(PreconnectedSpace (sp8)) :=
  have _h453 : Nonempty TopologyByExample.ConcentricCircles := condition33
  have _h454 : Nonempty (Circle × Circle) := condition156
  propLogic44 _ _ _ fact90 («conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact188 : CompactSpace (sp8) :=
  propLogic37 _ _ _ fact55 Shared00.fact288 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact189 : ¬(Finite (sp9)) :=
  propLogic100 _ _ _ Shared01.fact64 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact190 : ¬(Countable (sp9)) :=
  propLogic100 _ _ _ Shared01.fact52 («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact191 : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
private theorem fact192 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic102 _ _ _ Shared01.fact42 fact191 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact193 : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
private theorem fact194 : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
private theorem fact195 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar :=
  propLogic31 _ _ _ _ fact193 fact194 fact191 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (h3 := h3))
private theorem fact196 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic102 _ _ _ Shared01.fact77 fact195 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact197 : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
private theorem fact198 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic9 _ _ fact197 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact199 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic98 _ _ _ fact198 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact200 : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
private theorem fact201 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 _ _ fact200 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact202 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic98 _ _ _ fact201 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact203 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ fact200 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact204 : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
private theorem fact205 : ¬(FirstCountableTopology (sp9)) :=
  propLogic98 _ _ _ fact204 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact206 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
private theorem fact207 : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar :=
  propLogic75 _ _ _ _ fact193 fact194 fact206 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact208 : FrechetUrysohnSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact67 fact207 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact209 : SequentialSpace TopologyByExample.CompactUncountableStar :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact210 : SequentialSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact56 fact209 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact211 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact212 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact57 fact211 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact213 : TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact214 : TopologyByExample.RadialSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact72 fact213 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact215 : CountablyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact216 : SeqCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic27 _ _ _ fact209 fact215 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact217 : SeqCompactSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact75 fact216 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact218 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic107 _ _ _ Shared01.fact65 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact219 : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
private theorem fact220 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) :=
  propLogic5 _ _ fact219 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact221 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic105 _ _ _ Shared01.fact46 fact220 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact222 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic98 _ _ _ fact197 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact223 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact68 fact206 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact224 : CompletelyNormalSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact44 fact219 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact225 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic9 _ _ fact201 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact226 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic98 _ _ _ fact225 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic100 _ _ _ Shared01.fact74 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic100 _ _ _ Shared01.fact78 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact229 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic100 _ _ _ Shared01.fact63 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact230 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic100 _ _ _ Shared01.fact66 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact231 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ Shared01.fact38 fact193 Shared01.fact49 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact232 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 _ _ fact200 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact233 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic98 _ _ _ fact232 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact234 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_eberleinCompact
private theorem fact235 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact47 fact234 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact236 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact237 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact48 fact236 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition238 : Nonempty TopologyByExample.CompactUncountableStar := by
  have h540 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  exact h540
private theorem fact239 : ¬(PreconnectedSpace (sp9)) :=
  have _h539 : Nonempty Circle := condition155
  have _h541 : Nonempty TopologyByExample.CompactUncountableStar := condition238
  propLogic92 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact240 : CompactSpace (sp9) :=
  propLogic102 _ _ _ Shared01.fact38 fact193 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact241 : T2Space (sp9) :=
  propLogic102 _ _ _ Shared01.fact40 fact194 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact242 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact243 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ Shared01.fact56 («conditional_rule.alexandroff-duplicate-sequential» (X := (Circle)))
private theorem fact244 : TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ Shared01.fact72 («conditional_rule.alexandroff-duplicate-radial» (X := (Circle)))
private theorem fact245 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
private theorem fact246 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ fact245 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact247 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.CompactHausdorff.concentricCircles_hereditarilyParacompact
private theorem fact248 : ¬(SecondCountableTopology (sp5)) :=
  propLogic100 _ _ _ Shared03.fact217 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact249 : ¬(SecondCountableTopology (sp0)) :=
  propLogic49 _ _ fact248 («conditional_rule.uniform-cone-second-countable-reflection» (X := (sp5)))
private theorem fact250 : ¬(Finite (sp0)) :=
  propLogic9 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact251 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic4 _ _ fact5 («conditional_rule.uniform-cone-separable» (X := (sp5)))
private theorem fact252 : ¬(Countable (sp0)) :=
  propLogic9 _ _ fact251 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact253 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic4 _ _ fact2 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (sp5)))
private theorem fact254 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic4 _ _ fact3 («conditional_rule.uniform-cone-weight-at-most-c» (X := (sp5)))
private theorem fact255 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic49 _ _ fact4 («conditional_rule.uniform-cone-metrizable-reflection» (X := (sp5)))
private theorem fact256 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic4 _ _ fact6 («conditional_rule.uniform-cone-countable-chain-condition» (X := (sp5)))
private theorem fact257 : ¬(FirstCountableTopology (sp0)) :=
  propLogic4 _ _ fact7 («conditional_rule.uniform-cone-first-countable» (X := (sp5)))
private theorem fact258 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic49 _ _ fact8 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (sp5)))
private theorem fact259 : SequentialSpace (sp0) :=
  propLogic1 _ _ fact9 («conditional_rule.uniform-cone-sequential» (X := (sp5)))
private theorem fact260 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic91 _ _ _ _ fact30 fact31 fact10 («conditional_rule.uniform-cone-countable-tightness» (X := (sp5)))
private theorem fact261 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic49 _ _ fact11 («conditional_rule.uniform-cone-radial-reflection» (X := (sp5)))
private theorem fact262 : SeqCompactSpace (sp0) :=
  propLogic1 _ _ fact12 («conditional_rule.uniform-cone-sequentially-compact» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition263 : Nonempty (sp5) := by
  have h587 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition27
  let : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := h587
  have h586 : Nonempty (sp5) := inferInstance
  exact h586
private theorem fact264 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h588 : Nonempty (sp5) := condition263
  propLogic57 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (sp5)))
private theorem fact265 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic4 _ _ fact14 («conditional_rule.uniform-cone-contains-beta-nat» (X := (sp5)))
private theorem fact266 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic4 _ _ fact15 («conditional_rule.uniform-cone-perfectly-normal» (X := (sp5)))
private theorem fact267 : T2Space (sp0) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (sp5)))
private theorem fact268 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic49 _ _ fact17 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (sp5)))
private theorem fact269 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic29 _ _ _ fact267 fact268 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact270 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic4 _ _ fact18 («conditional_rule.uniform-cone-hereditarily-separable» (X := (sp5)))
private theorem fact271 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h603 : Nonempty (sp5) := condition263
  propLogic92 _ («conditional_rule.uniform-cone-not-scattered» (X := (sp5)))
private theorem fact272 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h606 : Nonempty (sp5) := condition263
  propLogic92 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (sp5)))
private theorem fact273 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h610 : Nonempty (sp5) := condition263
  propLogic92 _ («conditional_rule.uniform-cone-not-f-space» (X := (sp5)))
private theorem fact274 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic9 _ _ fact273 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp0)))
private theorem fact275 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic49 _ _ fact0 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (sp5)))
private theorem fact276 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic49 _ _ fact24 («conditional_rule.uniform-cone-dyadic-reflection» (X := (sp5)))
private theorem fact277 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic4 _ _ fact25 («conditional_rule.uniform-cone-eberlein-compact» (X := (sp5)))
private theorem fact278 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic4 _ _ fact26 («conditional_rule.uniform-cone-corson-compact» (X := (sp5)))
private theorem fact279 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic57 _ («conditional_rule.uniform-cone-path-connected» (X := (sp5)))
private theorem fact280 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact281 : CompactSpace (sp0) :=
  have _h626 : Nonempty (sp5) := condition263
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (sp5)))
private theorem fact282 : ¬(SecondCountableTopology (sp1)) :=
  propLogic118 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact217 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact283 : ¬(Finite (sp1)) :=
  propLogic9 _ _ fact282 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact284 : ¬(Countable (sp1)) :=
  propLogic150 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact211 («conditional_rule.wedge-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact285 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic150 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact206 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact286 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic118 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact205 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact287 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic118 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact234 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact288 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic118 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact230 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact289 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic150 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact213 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact290 : ¬(FirstCountableTopology (sp1)) :=
  propLogic150 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact225 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact291 : FrechetUrysohnSpace (sp1) :=
  propLogic154 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact212 Shared02.fact107 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact292 : SequentialSpace (sp1) :=
  propLogic151 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact214 Shared02.fact108 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact293 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic154 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact215 Shared02.fact109 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact294 : TopologyByExample.RadialSpace (sp1) :=
  propLogic151 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact229 Shared02.fact129 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact295 : SeqCompactSpace (sp1) :=
  propLogic151 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact239 Shared02.fact131 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact296 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic174 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact228 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact297 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic153 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact210 Shared02.fact98 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact298 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic118 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact236 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact299 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic106 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared02.fact124 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact300 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic149 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared02.fact95 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact301 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic118 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact231 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact302 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic118 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact238 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact303 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic118 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact237 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact304 : T2Space (sp1) :=
  propLogic151 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact204 Shared02.fact114 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact305 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic118 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact241 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact306 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic15 _ _ _ fact304 fact305 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact307 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic175 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact223 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h681 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h680 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact300 h681
  exact h680
private theorem fact309 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic8 _ _ fact289 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact310 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic149 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared02.fact113 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact311 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic149 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared02.fact102 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact312 : PreconnectedSpace (sp1) :=
  propLogic154 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact209 Shared02.fact97 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact313 : CompactSpace (sp1) :=
  propLogic154 _ _ _ _ _ Shared03.fact227 Shared02.fact122 Shared03.fact203 Shared02.fact94 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact314 : T1Space TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact315 : TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar :=
  have _h697 : Nonempty TopologyByExample.CompactUncountableStar := condition238
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact316 : ¬(SecondCountableTopology TopologyByExample.CompactUncountableStar) :=
  propLogic8 _ _ fact204 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact317 : ¬(SecondCountableTopology (sp2)) :=
  propLogic118 _ _ _ _ _ fact315 Shared00.fact188 fact316 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact318 : ¬(Finite (sp2)) :=
  propLogic9 _ _ fact317 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact319 : ¬(Countable TopologyByExample.CompactUncountableStar) :=
  propLogic9 _ _ fact201 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact320 : ¬(Countable (sp2)) :=
  propLogic150 _ _ _ _ _ fact315 Shared00.fact188 fact319 («conditional_rule.wedge-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact321 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic154 _ _ _ _ _ fact315 Shared00.fact188 fact191 Shared00.fact168 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact322 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic151 _ _ _ _ _ fact315 Shared00.fact188 fact195 Shared00.fact205 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact323 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic118 _ _ _ _ _ fact315 Shared00.fact188 fact198 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact324 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic118 _ _ _ _ _ fact315 Shared00.fact188 fact201 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact325 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic150 _ _ _ _ _ fact315 Shared00.fact188 fact200 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact326 : ¬(FirstCountableTopology (sp2)) :=
  propLogic150 _ _ _ _ _ fact315 Shared00.fact188 fact204 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact327 : FrechetUrysohnSpace (sp2) :=
  propLogic154 _ _ _ _ _ fact315 Shared00.fact188 fact207 Shared00.fact179 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact328 : SequentialSpace (sp2) :=
  propLogic151 _ _ _ _ _ fact315 Shared00.fact188 fact209 Shared00.fact180 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact329 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic154 _ _ _ _ _ fact315 Shared00.fact188 fact211 Shared00.fact181 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact330 : TopologyByExample.RadialSpace (sp2) :=
  propLogic151 _ _ _ _ _ fact315 Shared00.fact188 fact213 Shared00.fact200 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact331 : SeqCompactSpace (sp2) :=
  propLogic151 _ _ _ _ _ fact315 Shared00.fact188 fact216 Shared00.fact204 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact332 : ¬(AlexandrovDiscrete TopologyByExample.CompactUncountableStar) :=
  propLogic9 _ _ fact204 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact333 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar :=
  propLogic176 _ _ _ fact209 fact332 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.CompactUncountableStar)) (h2 := h2))
private theorem fact334 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic174 _ _ _ _ _ fact315 Shared00.fact188 fact333 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact335 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic153 _ _ _ _ _ fact315 Shared00.fact188 fact220 Shared00.fact174 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact336 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic118 _ _ _ _ _ fact315 Shared00.fact188 fact197 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact337 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic151 _ _ _ _ _ fact315 Shared00.fact188 fact206 Shared00.fact190 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact338 : CompletelyNormalSpace (sp2) :=
  propLogic154 _ _ _ _ _ fact315 Shared00.fact188 fact219 Shared00.fact172 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact339 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic118 _ _ _ _ _ fact315 Shared00.fact188 fact225 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact340 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.locallyArcConnectedSpace
private theorem fact341 : ¬(DiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogic9 _ _ fact198 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact342 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) :=
  propLogic26 _ _ _ fact340 fact341 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact343 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic118 _ _ _ _ _ fact315 Shared00.fact188 fact342 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact344 : LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic2 _ _ fact340 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact345 : LocallyConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact346 : ¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) :=
  propLogic21 _ _ _ fact345 fact197 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic118 _ _ _ _ _ fact315 Shared00.fact188 fact346 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact348 : T2Space (sp2) :=
  propLogic151 _ _ _ _ _ fact315 Shared00.fact188 fact194 Shared00.fact185 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact349 : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.arcConnectedSpace
private theorem fact350 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact351 : PreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact352 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic21 _ _ _ fact351 fact341 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact353 : ¬(TotallySeparatedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 _ _ fact352 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact354 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic118 _ _ _ _ _ fact315 Shared00.fact188 fact353 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact355 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic15 _ _ _ fact348 fact354 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact356 : ¬(Finite TopologyByExample.CompactUncountableStar) :=
  propLogic9 _ _ fact316 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact357 : ¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) :=
  propLogic20 _ _ _ _ _ fact193 fact194 fact356 fact220 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (h4 := h4))
private theorem fact358 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic175 _ _ _ _ _ fact315 Shared00.fact188 fact357 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h780 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp2)) → (FirstCountableTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp2) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp2))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp2))
  have h779 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic30 (TopologyByExample.CountablyTightSpace (sp2)) (FirstCountableTopology (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact329 fact326 h780
  exact h779
private theorem fact360 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic8 _ _ fact325 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact361 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic149 _ _ _ _ _ fact315 Shared00.fact188 Shared00.fact184 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact362 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic149 _ _ _ _ _ fact315 Shared00.fact188 Shared00.fact177 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact363 : PreconnectedSpace (sp2) :=
  propLogic154 _ _ _ _ _ fact315 Shared00.fact188 fact351 Shared00.fact173 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact364 : CompactSpace (sp2) :=
  propLogic154 _ _ _ _ _ fact315 Shared00.fact188 fact193 Shared00.fact170 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact365 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic9 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact366 : ¬(SecondCountableTopology (sp7)) :=
  propLogic49 _ _ fact365 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact367 : ¬(Finite (sp7)) :=
  propLogic9 _ _ fact366 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact368 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic4 _ _ fact47 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact369 : ¬(Countable (sp7)) :=
  propLogic9 _ _ fact368 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact370 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact38 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact371 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic1 _ _ fact41 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact372 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic49 _ _ fact48 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact373 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic4 _ _ fact46 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact374 : FirstCountableTopology (sp7) :=
  propLogic1 _ _ fact40 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact375 : FrechetUrysohnSpace (sp7) :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact376 : SequentialSpace (sp7) :=
  propLogic1 _ _ fact243 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact377 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic91 _ _ _ _ fact55 fact56 fact58 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact378 : TopologyByExample.RadialSpace (sp7) :=
  propLogic2 _ _ fact375 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact379 : SeqCompactSpace (sp7) :=
  propLogic1 _ _ fact60 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact380 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h822 : Nonempty TopologyByExample.ConcentricCircles := condition33
  propLogic57 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact381 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic4 _ _ fact246 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact382 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic4 _ _ fact66 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact383 : T2Space (sp7) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact384 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic10 _ _ fact66 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact385 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic29 _ _ _ fact383 fact384 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact386 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic4 _ _ fact70 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact387 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h837 : Nonempty TopologyByExample.ConcentricCircles := condition33
  propLogic92 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact388 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h840 : Nonempty TopologyByExample.ConcentricCircles := condition33
  propLogic92 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact389 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h844 : Nonempty TopologyByExample.ConcentricCircles := condition33
  propLogic92 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact390 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic9 _ _ fact389 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp7)))
private theorem fact391 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic49 _ _ fact32 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact392 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic49 _ _ fact86 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact393 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic1 _ _ fact183 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact394 : TopologyByExample.CorsonCompactSpace (sp7) :=
  propLogic1 _ _ fact185 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact395 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic57 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact396 : PreconnectedSpace (sp7) :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact397 : CompactSpace (sp7) :=
  have _h860 : Nonempty TopologyByExample.ConcentricCircles := condition33
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact398 : ¬(PreirreducibleSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 _ _ fact200 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact399 : ¬(ExtremallyDisconnected TopologyByExample.CompactUncountableStar) :=
  propLogic18 _ _ _ fact351 fact398 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactUncountableStar)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := by
  have h867 : (CompactSpace TopologyByExample.CompactUncountableStar) → (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) → (FirstCountableTopology TopologyByExample.CompactUncountableStar) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactUncountableStar
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.CompactUncountableStar := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
  have h866 : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := propLogic78 (CompactSpace TopologyByExample.CompactUncountableStar) (FirstCountableTopology TopologyByExample.CompactUncountableStar) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) fact193 fact206 fact204 h867
  exact h866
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
theorem witness5 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact34, fact36, fact39, fact42, fact49, fact50, fact51, fact52, fact54, fact57, fact59, fact53, fact61, fact63, fact64, fact67, fact68, fact69, fact71, fact73, fact78, fact80, fact83, fact85, fact87, fact88, fact89, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13836 : Nat).testBit i.val) :=
  Core.mk_realises 13836 (dec_false fact34) (dec_false fact36) (dec_true fact39) (dec_true fact42) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact54) (dec_true fact57) (dec_true fact59) (dec_false fact53) (dec_true fact61) (dec_true fact63) (dec_false fact64) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_false fact78) (dec_false fact80) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13836 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact92, fact93⟩, realises5⟩
-- 0000000011111100000000000010: product(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact114, fact113, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact103, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67124992 : Nat).testBit i.val) :=
  Core.mk_realises 67124992 (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact104) (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact114) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact103) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67124992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact124, fact112⟩, realises97⟩
-- 0000000011111100110000000010: sum(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  Core.mk_realises 67321600 (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_true fact134) (dec_true fact135) (dec_true fact136) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact153, fact154⟩, realises100⟩
-- 0011000111111100000000000110: product(concentric-circles, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (Circle × Circle)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) := ⟨fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact175, fact174, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact184, fact186, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  Core.mk_realises 100679564 (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_true fact165) (dec_true fact166) (dec_true fact167) (dec_true fact168) (dec_true fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact175) (dec_false fact174) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact184) (dec_true fact186) (dec_false fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (Circle × Circle)), inferInstance, ⟨fact188, fact173⟩, realises111⟩
-- 0011000011111100110000000110: sum(circle, compact-uncountable-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(Finite ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), @OrderTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) := ⟨fact189, fact190, fact192, fact196, fact199, fact202, fact203, fact205, fact208, fact210, fact212, fact214, fact217, fact218, fact221, fact222, fact223, fact224, fact226, fact227, fact228, fact229, fact230, fact231, fact233, fact235, fact237, fact239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  Core.mk_realises 100876044 (dec_false fact189) (dec_false fact190) (dec_true fact192) (dec_true fact196) (dec_false fact199) (dec_false fact202) (dec_false fact203) (dec_false fact205) (dec_true fact208) (dec_true fact210) (dec_true fact212) (dec_true fact214) (dec_true fact217) (dec_true fact218) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact233) (dec_true fact235) (dec_true fact237) (dec_false fact239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), inferInstance, ⟨fact240, fact241⟩, realises113⟩
-- 0011000111111100110000000110: concentric-circles
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(Finite TopologyByExample.ConcentricCircles)) ∧ (¬(Countable TopologyByExample.ConcentricCircles)) ∧ (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConcentricCircles) ∧ (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) ∧ (SequentialSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles) ∧ (SeqCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles) ∧ (CompletelyNormalSpace TopologyByExample.ConcentricCircles) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles) ∧ (¬(PreconnectedSpace TopologyByExample.ConcentricCircles)) := ⟨fact32, fact35, fact38, fact41, fact48, fact47, fact46, fact40, fact242, fact243, fact58, fact244, fact60, fact62, fact246, fact66, fact247, fact245, fact70, fact72, fact77, fact79, fact82, fact84, fact86, fact183, fact185, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (TopologyByExample.ConcentricCircles) = (fun i ↦ (100876172 : Nat).testBit i.val) :=
  Core.mk_realises 100876172 (dec_false fact32) (dec_false fact35) (dec_true fact38) (dec_true fact41) (dec_false fact48) (dec_false fact47) (dec_false fact46) (dec_true fact40) (dec_true fact242) (dec_true fact243) (dec_true fact58) (dec_true fact244) (dec_true fact60) (dec_true fact62) (dec_false fact246) (dec_false fact66) (dec_true fact247) (dec_true fact245) (dec_false fact70) (dec_false fact72) (dec_false fact77) (dec_false fact79) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_true fact183) (dec_true fact185) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876172 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConcentricCircles), inferInstance, ⟨fact55, fact56⟩, realises114⟩
-- 0000000001101100000000000001: uniform-cone(sum(compact-supercontinuum-star, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact250, fact252, fact253, fact254, fact255, fact251, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact264, fact265, fact266, fact269, fact268, fact270, fact271, fact272, fact274, fact273, fact275, fact276, fact277, fact278, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231552 : Nat).testBit i.val) :=
  Core.mk_realises 134231552 (dec_false fact250) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact251) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_false fact261) (dec_true fact262) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact269) (dec_false fact268) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact274) (dec_false fact273) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact281, fact267⟩, realises134⟩
-- 0000000011111100000000000001: wedge(compact-supercontinuum-star, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) := ⟨fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact306, fact307, fact308, fact309, fact310, fact311, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  Core.mk_realises 134233856 (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_true fact292) (dec_true fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), inferInstance, ⟨fact313, fact304⟩, realises140⟩
-- 0011000011111100110000000001: wedge(compact-uncountable-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) := ⟨fact318, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact334, fact335, fact336, fact337, fact338, fact339, fact343, fact347, fact355, fact358, fact359, fact360, fact361, fact362, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  Core.mk_realises 134430476 (dec_false fact318) (dec_false fact320) (dec_true fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_true fact328) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_false fact339) (dec_false fact343) (dec_false fact347) (dec_false fact355) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact364, fact348⟩, realises156⟩
-- 0011000111111100000000000111: uniform-cone(concentric-circles)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) := ⟨fact367, fact369, fact370, fact371, fact372, fact368, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact385, fact384, fact386, fact387, fact388, fact390, fact389, fact391, fact392, fact393, fact394, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  Core.mk_realises 234897292 (dec_false fact367) (dec_false fact369) (dec_true fact370) (dec_true fact371) (dec_false fact372) (dec_false fact368) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_false fact385) (dec_false fact384) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact390) (dec_false fact389) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_true fact394) (dec_true fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), inferInstance, ⟨fact397, fact383⟩, realises172⟩
-- 0011000011111100110000000111: compact-uncountable-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(Finite TopologyByExample.CompactUncountableStar)) ∧ (¬(Countable TopologyByExample.CompactUncountableStar)) ∧ (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.CompactUncountableStar)) ∧ (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) ∧ (SequentialSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar) ∧ (SeqCompactSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) ∧ (CompletelyNormalSpace TopologyByExample.CompactUncountableStar) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(ExtremallyDisconnected TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar) ∧ (PreconnectedSpace TopologyByExample.CompactUncountableStar) := ⟨fact356, fact319, fact191, fact195, fact198, fact201, fact200, fact204, fact207, fact209, fact211, fact213, fact216, fact333, fact220, fact197, fact206, fact219, fact225, fact342, fact346, fact399, fact357, fact400, fact232, fact234, fact236, fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.CompactUncountableStar) = (fun i ↦ (235093772 : Nat).testBit i.val) :=
  Core.mk_realises 235093772 (dec_false fact356) (dec_false fact319) (dec_true fact191) (dec_true fact195) (dec_false fact198) (dec_false fact201) (dec_false fact200) (dec_false fact204) (dec_true fact207) (dec_true fact209) (dec_true fact211) (dec_true fact213) (dec_true fact216) (dec_true fact333) (dec_false fact220) (dec_false fact197) (dec_true fact206) (dec_true fact219) (dec_false fact225) (dec_false fact342) (dec_false fact346) (dec_false fact399) (dec_false fact357) (dec_false fact400) (dec_false fact232) (dec_true fact234) (dec_true fact236) (dec_true fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093772 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactUncountableStar), inferInstance, ⟨fact193, fact194⟩, realises174⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
