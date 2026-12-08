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
private noncomputable abbrev sp8 := (Circle) ⊕ (TopologyByExample.CompactUncountableStar)
private theorem fact0 : ¬(Finite (sp5)) :=
  propLogic63 _ _ _ Shared03.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact1 : ¬(Countable (sp5)) :=
  propLogic63 _ _ _ Shared03.fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact2 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared03.fact149 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact3 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic63 _ _ _ Shared03.fact148 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic63 _ _ _ Shared03.fact178 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic63 _ _ _ Shared03.fact156 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ Shared03.fact158 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp5)) :=
  propLogic63 _ _ _ Shared03.fact170 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic61 _ _ _ Shared01.fact132 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact9 : SequentialSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact159 Shared01.fact138 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact10 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact160 Shared01.fact139 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact11 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic61 _ _ _ Shared01.fact151 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact12 : SeqCompactSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact183 Shared01.fact145 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic72 _ _ _ Shared03.fact174 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic68 _ _ _ Shared03.fact153 Shared01.fact131 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact15 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic63 _ _ _ Shared03.fact180 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact16 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic61 _ _ _ Shared01.fact147 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact17 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic61 _ _ _ Shared01.fact122 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact18 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic63 _ _ _ Shared03.fact175 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic63 _ _ _ Shared03.fact182 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic63 _ _ _ Shared03.fact181 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact21 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic63 _ _ _ Shared03.fact168 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact22 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic63 _ _ _ Shared03.fact169 («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact23 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared03.fact146 Shared01.fact121 Shared03.fact177 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact24 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic63 _ _ _ Shared03.fact165 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact25 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic61 _ _ _ Shared01.fact140 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact26 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic61 _ _ _ Shared01.fact133 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact27 : ¬(PreconnectedSpace (sp5)) :=
  have _h56 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h57 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact28 : CompactSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact146 Shared01.fact121 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact29 : T2Space (sp5) :=
  propLogic65 _ _ _ Shared03.fact147 Shared01.fact124 («conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact30 : ¬(Finite (sp6)) :=
  have _h64 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h65 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ Shared01.fact67 («conditional_rule.product-finite» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact31 : ¬(Countable (sp6)) :=
  have _h68 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h69 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ Shared01.fact53 («conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact32 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic18 _ _ _ Shared01.fact44 Shared01.fact120 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact33 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic18 _ _ _ Shared01.fact80 Shared01.fact152 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact34 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h76 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h77 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ Shared01.fact73 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact35 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  have _h80 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic69 _ _ Shared01.fact69 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact36 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h83 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic69 _ _ Shared01.fact54 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact37 : ¬(FirstCountableTopology (sp6)) :=
  have _h86 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic69 _ _ Shared01.fact144 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact38 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h90 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h91 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact151 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact39 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic12 _ _ fact38 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact40 : SequentialSpace (sp6) :=
  propLogic64 _ _ _ _ _ _ _ _ _ Shared01.fact45 Shared01.fact46 Shared01.fact55 Shared01.fact138 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact41 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic66 _ _ _ _ _ _ _ Shared01.fact45 Shared01.fact46 Shared01.fact58 Shared01.fact139 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact42 : SeqCompactSpace (sp6) :=
  propLogic18 _ _ _ Shared01.fact77 Shared01.fact145 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact43 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h101 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h102 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic72 _ _ _ Shared01.fact65 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact44 : T2Space (sp6) :=
  propLogic18 _ _ _ Shared01.fact46 Shared01.fact124 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact45 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic41 _ _ _ fact44 fact42 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact46 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h109 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic69 _ _ Shared01.fact74 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact47 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h112 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h113 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic62 _ _ _ Shared01.fact147 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact48 : ¬(CompletelyNormalSpace (sp6)) :=
  have _h116 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic69 _ _ Shared01.fact122 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact49 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h119 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h120 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic73 _ _ _ Shared01.fact70 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact50 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h123 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h124 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ Shared01.fact76 («conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact51 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h127 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h128 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ Shared01.fact81 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact52 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h131 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic69 _ _ Shared01.fact63 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact53 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h134 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h135 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic73 _ _ _ Shared01.fact66 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact54 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h138 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h139 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic74 _ _ _ _ _ Shared01.fact45 Shared01.fact52 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact55 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h142 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h143 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ Shared01.fact60 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact56 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h146 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h147 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared01.fact140 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact57 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h150 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h151 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic61 _ _ _ Shared01.fact133 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact58 : ¬(PreconnectedSpace (sp6)) :=
  have _h154 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have _h155 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic63 _ _ _ Shared01.fact49 («conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact59 : CompactSpace (sp6) :=
  propLogic18 _ _ _ Shared01.fact45 Shared01.fact121 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact60 : ¬(Finite (sp3)) :=
  have _h160 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h161 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic63 _ _ _ Shared03.fact163 («conditional_rule.product-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact61 : ¬(Countable (sp3)) :=
  have _h164 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h165 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic63 _ _ _ Shared03.fact157 («conditional_rule.product-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact62 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  have _h168 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h169 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic63 _ _ _ Shared03.fact149 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact63 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  have _h172 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h173 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic63 _ _ _ Shared03.fact148 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact64 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h176 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h177 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic63 _ _ _ Shared03.fact178 («conditional_rule.product-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact65 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h180 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic69 _ _ Shared03.fact156 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact66 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h183 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic69 _ _ Shared03.fact158 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact67 : ¬(FirstCountableTopology (sp3)) :=
  have _h186 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic69 _ _ Shared03.fact170 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact68 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic18 _ _ _ Shared03.fact145 Shared02.fact188 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact69 : FrechetUrysohnSpace (sp3) :=
  propLogic7 _ _ fact68 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp3)))
private theorem fact70 : SequentialSpace (sp3) :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp3)))
private theorem fact71 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic66 _ _ _ _ _ _ _ Shared03.fact146 Shared03.fact147 Shared03.fact160 Shared02.fact204 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact72 : TopologyByExample.RadialSpace (sp3) :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact73 : SeqCompactSpace (sp3) :=
  propLogic18 _ _ _ Shared03.fact183 Shared02.fact221 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact74 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h201 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h202 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic72 _ _ _ Shared03.fact174 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact75 : T2Space (sp3) :=
  propLogic18 _ _ _ Shared03.fact147 Shared02.fact191 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact76 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic41 _ _ _ fact75 fact73 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact77 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h209 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic69 _ _ Shared03.fact180 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact78 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic151 _ _ _ _ _ _ _ _ _ Shared03.fact146 Shared03.fact171 Shared03.fact163 Shared02.fact219 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact79 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic4 _ _ _ fact75 fact78 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact80 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h216 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h217 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic73 _ _ _ Shared03.fact175 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact81 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h220 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h221 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic63 _ _ _ Shared03.fact182 («conditional_rule.product-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact82 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h224 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h225 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic63 _ _ _ Shared03.fact181 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact83 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h228 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic69 _ _ Shared03.fact168 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact84 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h231 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h232 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic73 _ _ _ Shared03.fact169 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact85 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h235 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h236 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic74 _ _ _ _ _ Shared03.fact146 Shared03.fact177 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact86 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h239 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h240 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic63 _ _ _ Shared03.fact165 («conditional_rule.product-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact87 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h243 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h244 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic61 _ _ _ Shared02.fact209 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact88 : ¬(PreconnectedSpace (sp3)) :=
  have _h247 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h248 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic61 _ _ _ Shared02.fact197 («conditional_rule.product-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact89 : CompactSpace (sp3) :=
  propLogic18 _ _ _ Shared03.fact146 Shared02.fact189 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact90 : ¬(Finite (sp4)) :=
  propLogic63 _ _ _ Shared03.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact91 : ¬(Countable (sp4)) :=
  propLogic63 _ _ _ Shared03.fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact92 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared03.fact149 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact93 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic63 _ _ _ Shared03.fact148 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact94 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact178 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact95 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact156 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact96 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ Shared03.fact158 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact97 : ¬(FirstCountableTopology (sp4)) :=
  propLogic63 _ _ _ Shared03.fact170 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact98 : FrechetUrysohnSpace (sp4) :=
  propLogic65 _ _ _ Shared03.fact154 Shared02.fact202 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact99 : SequentialSpace (sp4) :=
  propLogic65 _ _ _ Shared03.fact159 Shared02.fact203 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact100 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic65 _ _ _ Shared03.fact160 Shared02.fact204 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact101 : TopologyByExample.RadialSpace (sp4) :=
  propLogic65 _ _ _ Shared03.fact155 Shared02.fact220 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact102 : SeqCompactSpace (sp4) :=
  propLogic65 _ _ _ Shared03.fact183 Shared02.fact221 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact103 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic72 _ _ _ Shared03.fact174 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact104 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic68 _ _ _ Shared03.fact153 Shared02.fact198 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact105 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact180 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact106 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic65 _ _ _ Shared03.fact150 Shared02.fact190 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact107 : CompletelyNormalSpace (sp4) :=
  propLogic65 _ _ _ Shared03.fact151 Shared02.fact192 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact108 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact175 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact109 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact182 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact110 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact181 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact111 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic63 _ _ _ Shared03.fact168 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact112 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact169 («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact113 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared03.fact146 Shared02.fact189 Shared03.fact177 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact114 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact165 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact115 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact209 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact116 : TopologyByExample.CorsonCompactSpace (sp4) :=
  propLogic65 _ _ _ Shared03.fact145 Shared02.fact188 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact117 : ¬(PreconnectedSpace (sp4)) :=
  have _h307 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  have _h308 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact118 : CompactSpace (sp4) :=
  propLogic65 _ _ _ Shared03.fact146 Shared02.fact189 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact119 : T2Space (sp4) :=
  propLogic65 _ _ _ Shared03.fact147 Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact120 : ¬(Finite (sp8)) :=
  propLogic63 _ _ _ Shared01.fact16 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact121 : ¬(Countable (sp8)) :=
  propLogic63 _ _ _ Shared01.fact18 («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact122 : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
private theorem fact123 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic65 _ _ _ Shared01.fact5 fact122 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact124 : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
private theorem fact125 : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
private theorem fact126 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar :=
  propLogic20 _ _ _ _ fact124 fact125 fact122 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (h3 := h3))
private theorem fact127 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic65 _ _ _ Shared01.fact41 fact126 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact128 : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
private theorem fact129 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic12 _ _ fact128 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact130 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic61 _ _ _ fact129 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact131 : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
private theorem fact132 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact133 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic61 _ _ _ fact132 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact134 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ fact131 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact135 : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
private theorem fact136 : ¬(FirstCountableTopology (sp8)) :=
  propLogic61 _ _ _ fact135 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact137 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
private theorem fact138 : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar :=
  propLogic43 _ _ _ _ fact124 fact125 fact137 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact139 : FrechetUrysohnSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact31 fact138 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact140 : SequentialSpace TopologyByExample.CompactUncountableStar :=
  propLogic7 _ _ fact138 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact141 : SequentialSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact38 fact140 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact142 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact143 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact25 fact142 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact144 : TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar :=
  propLogic7 _ _ fact138 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact145 : TopologyByExample.RadialSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact35 fact144 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact146 : CountablyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic7 _ _ fact124 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact147 : SeqCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic15 _ _ _ fact140 fact146 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact148 : SeqCompactSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact39 fact147 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact149 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic72 _ _ _ Shared01.fact29 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact150 : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
private theorem fact151 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact152 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic68 _ _ _ Shared01.fact13 fact151 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact153 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic61 _ _ _ fact128 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact154 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact32 fact137 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact155 : CompletelyNormalSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact7 fact150 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact156 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic12 _ _ fact132 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact157 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic61 _ _ _ fact156 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact158 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic63 _ _ _ Shared01.fact36 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic63 _ _ _ Shared01.fact42 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact160 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic63 _ _ _ Shared01.fact28 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact161 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic63 _ _ _ Shared01.fact30 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact162 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared01.fact1 fact124 Shared01.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact163 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact164 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic61 _ _ _ fact163 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact165 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_eberleinCompact
private theorem fact166 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact14 fact165 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact167 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact168 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact15 fact167 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact169 : ¬(PreconnectedSpace (sp8)) :=
  have _h395 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h396 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact170 : CompactSpace (sp8) :=
  propLogic65 _ _ _ Shared01.fact1 fact124 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact171 : T2Space (sp8) :=
  propLogic65 _ _ _ Shared01.fact3 fact125 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact172 : TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles :=
  propLogic7 _ _ Shared01.fact56 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact173 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
private theorem fact174 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact175 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.CompactHausdorff.concentricCircles_hereditarilyParacompact
private theorem fact176 : ¬(SecondCountableTopology (sp5)) :=
  propLogic63 _ _ _ Shared03.fact162 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact177 : ¬(SecondCountableTopology (sp0)) :=
  propLogic77 _ _ fact176 («conditional_rule.uniform-cone-second-countable-reflection» (X := (sp5)))
private theorem fact178 : ¬(Finite (sp0)) :=
  propLogic12 _ _ fact177 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact179 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic88 _ _ fact5 («conditional_rule.uniform-cone-separable» (X := (sp5)))
private theorem fact180 : ¬(Countable (sp0)) :=
  propLogic12 _ _ fact179 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact181 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic88 _ _ fact2 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (sp5)))
private theorem fact182 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic88 _ _ fact3 («conditional_rule.uniform-cone-weight-at-most-c» (X := (sp5)))
private theorem fact183 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic77 _ _ fact4 («conditional_rule.uniform-cone-metrizable-reflection» (X := (sp5)))
private theorem fact184 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ fact6 («conditional_rule.uniform-cone-countable-chain-condition» (X := (sp5)))
private theorem fact185 : ¬(FirstCountableTopology (sp0)) :=
  propLogic88 _ _ fact7 («conditional_rule.uniform-cone-first-countable» (X := (sp5)))
private theorem fact186 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic77 _ _ fact8 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (sp5)))
private theorem fact187 : SequentialSpace (sp0) :=
  propLogic78 _ _ fact9 («conditional_rule.uniform-cone-sequential» (X := (sp5)))
private theorem fact188 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic152 _ _ _ _ fact28 fact29 fact10 («conditional_rule.uniform-cone-countable-tightness» (X := (sp5)))
private theorem fact189 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic77 _ _ fact11 («conditional_rule.uniform-cone-radial-reflection» (X := (sp5)))
private theorem fact190 : SeqCompactSpace (sp0) :=
  propLogic78 _ _ fact12 («conditional_rule.uniform-cone-sequentially-compact» (X := (sp5)))
private theorem fact191 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have h438 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  let : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := h438
  have _h437 : Nonempty (sp5) := inferInstance
  propLogic91 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (sp5)))
private theorem fact192 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic88 _ _ fact14 («conditional_rule.uniform-cone-contains-beta-nat» (X := (sp5)))
private theorem fact193 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic88 _ _ fact15 («conditional_rule.uniform-cone-perfectly-normal» (X := (sp5)))
private theorem fact194 : T2Space (sp0) :=
  propLogic7 _ _ fact29 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (sp5)))
private theorem fact195 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic77 _ _ fact17 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (sp5)))
private theorem fact196 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic4 _ _ _ fact194 fact195 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact197 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic88 _ _ fact18 («conditional_rule.uniform-cone-hereditarily-separable» (X := (sp5)))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h454 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  let : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := h454
  have _h453 : Nonempty (sp5) := inferInstance
  propLogic71 _ («conditional_rule.uniform-cone-not-scattered» (X := (sp5)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h458 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  let : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := h458
  have _h457 : Nonempty (sp5) := inferInstance
  propLogic71 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (sp5)))
private theorem fact200 : ¬(TopologyByExample.FSpace (sp0)) :=
  have h463 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  let : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := h463
  have _h462 : Nonempty (sp5) := inferInstance
  propLogic71 _ («conditional_rule.uniform-cone-not-f-space» (X := (sp5)))
private theorem fact201 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic12 _ _ fact200 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp0)))
private theorem fact202 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic77 _ _ fact0 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (sp5)))
private theorem fact203 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact204 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic88 _ _ fact25 («conditional_rule.uniform-cone-eberlein-compact» (X := (sp5)))
private theorem fact205 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic88 _ _ fact26 («conditional_rule.uniform-cone-corson-compact» (X := (sp5)))
private theorem fact206 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (sp5)))
private theorem fact207 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact208 : CompactSpace (sp0) :=
  have h480 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  let : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := h480
  have _h479 : Nonempty (sp5) := inferInstance
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (sp5)))
private theorem fact209 : ¬(SecondCountableTopology (sp1)) :=
  propLogic86 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact162 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact210 : ¬(Finite (sp1)) :=
  propLogic12 _ _ fact209 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact211 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic86 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact156 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact212 : ¬(Countable (sp1)) :=
  propLogic12 _ _ fact211 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact213 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic124 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact149 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact214 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic86 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact148 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact215 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic86 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact178 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact216 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic124 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact158 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact217 : ¬(FirstCountableTopology (sp1)) :=
  propLogic124 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact170 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact218 : FrechetUrysohnSpace (sp1) :=
  propLogic128 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact154 Shared00.fact80 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact219 : SequentialSpace (sp1) :=
  propLogic125 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact159 Shared00.fact81 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact220 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic128 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact160 Shared00.fact82 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact221 : TopologyByExample.RadialSpace (sp1) :=
  propLogic125 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact155 Shared00.fact105 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact222 : SeqCompactSpace (sp1) :=
  propLogic125 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact183 Shared00.fact107 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact223 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic153 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact174 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact224 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic127 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact153 Shared00.fact71 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact225 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic86 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact180 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact226 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic70 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared00.fact100 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact227 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic154 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared00.fact68 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact228 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic86 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact175 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact229 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic86 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact182 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact230 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic86 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact181 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact231 : T2Space (sp1) :=
  propLogic125 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact147 Shared00.fact87 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact232 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic86 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact185 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact233 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic21 _ _ _ fact231 fact232 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact234 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic155 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact169 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h535 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h534 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact227 h535
  exact h534
private theorem fact236 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact237 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic154 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared00.fact86 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact238 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic154 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared00.fact75 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact239 : PreconnectedSpace (sp1) :=
  propLogic128 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact152 Shared00.fact70 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact240 : CompactSpace (sp1) :=
  propLogic128 _ _ _ _ _ Shared03.fact172 Shared00.fact97 Shared03.fact146 Shared00.fact67 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact241 : T1Space TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact242 : TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar :=
  have _h551 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact243 : ¬(SecondCountableTopology TopologyByExample.CompactUncountableStar) :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact244 : ¬(SecondCountableTopology (sp2)) :=
  propLogic86 _ _ _ _ _ fact242 Shared00.fact163 fact243 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact245 : ¬(Finite (sp2)) :=
  propLogic12 _ _ fact244 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact246 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic86 _ _ _ _ _ fact242 Shared00.fact163 fact132 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact247 : ¬(Countable (sp2)) :=
  propLogic12 _ _ fact246 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact248 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic128 _ _ _ _ _ fact242 Shared00.fact163 fact122 Shared00.fact144 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact249 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic125 _ _ _ _ _ fact242 Shared00.fact163 fact126 Shared00.fact180 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact250 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic86 _ _ _ _ _ fact242 Shared00.fact163 fact129 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact251 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic124 _ _ _ _ _ fact242 Shared00.fact163 fact131 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact252 : ¬(FirstCountableTopology (sp2)) :=
  propLogic124 _ _ _ _ _ fact242 Shared00.fact163 fact135 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact253 : FrechetUrysohnSpace (sp2) :=
  propLogic128 _ _ _ _ _ fact242 Shared00.fact163 fact138 Shared00.fact155 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact254 : SequentialSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact242 Shared00.fact163 fact140 Shared00.fact156 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact255 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic128 _ _ _ _ _ fact242 Shared00.fact163 fact142 Shared00.fact157 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact256 : TopologyByExample.RadialSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact242 Shared00.fact163 fact144 Shared00.fact175 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact257 : SeqCompactSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact242 Shared00.fact163 fact147 Shared00.fact179 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact258 : ¬(DiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogic12 _ _ fact129 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact259 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) :=
  propLogic19 _ _ _ fact140 fact258 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact260 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar :=
  propLogic24 _ _ _ fact241 fact259 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactUncountableStar)) (h2 := h2))
private theorem fact261 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic153 _ _ _ _ _ fact242 Shared00.fact163 fact260 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact262 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic127 _ _ _ _ _ fact242 Shared00.fact163 fact151 Shared00.fact150 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact263 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic86 _ _ _ _ _ fact242 Shared00.fact163 fact128 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact264 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact242 Shared00.fact163 fact137 Shared00.fact165 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact265 : CompletelyNormalSpace (sp2) :=
  propLogic128 _ _ _ _ _ fact242 Shared00.fact163 fact150 Shared00.fact148 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact266 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic86 _ _ _ _ _ fact242 Shared00.fact163 fact156 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact267 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.locallyArcConnectedSpace
private theorem fact268 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) :=
  propLogic19 _ _ _ fact267 fact258 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact269 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic86 _ _ _ _ _ fact242 Shared00.fact163 fact268 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact270 : LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic7 _ _ fact267 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact271 : LocallyConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact270 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact272 : ¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) :=
  propLogic16 _ _ _ fact271 fact128 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic86 _ _ _ _ _ fact242 Shared00.fact163 fact272 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact274 : T2Space (sp2) :=
  propLogic125 _ _ _ _ _ fact242 Shared00.fact163 fact125 Shared00.fact161 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact275 : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.arcConnectedSpace
private theorem fact276 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact277 : PreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact278 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic16 _ _ _ fact277 fact258 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact279 : ¬(TotallySeparatedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact280 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic86 _ _ _ _ _ fact242 Shared00.fact163 fact279 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact281 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic21 _ _ _ fact274 fact280 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact282 : ¬(Finite TopologyByExample.CompactUncountableStar) :=
  propLogic12 _ _ fact243 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact283 : ¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) :=
  propLogic23 _ _ _ _ _ fact124 fact125 fact282 fact151 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (h4 := h4))
private theorem fact284 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic155 _ _ _ _ _ fact242 Shared00.fact163 fact283 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h632 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp2)) → (FirstCountableTopology (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp2) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp2))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp2))
  have h631 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic40 (TopologyByExample.CountablyTightSpace (sp2)) (FirstCountableTopology (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact255 fact252 h632
  exact h631
private theorem fact286 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact287 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic154 _ _ _ _ _ fact242 Shared00.fact163 Shared00.fact160 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact288 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic154 _ _ _ _ _ fact242 Shared00.fact163 Shared00.fact153 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact289 : PreconnectedSpace (sp2) :=
  propLogic128 _ _ _ _ _ fact242 Shared00.fact163 fact277 Shared00.fact149 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact290 : CompactSpace (sp2) :=
  propLogic128 _ _ _ _ _ fact242 Shared00.fact163 fact124 Shared00.fact146 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact291 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic12 _ _ Shared01.fact69 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact292 : ¬(SecondCountableTopology (sp7)) :=
  propLogic77 _ _ fact291 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact293 : ¬(Finite (sp7)) :=
  propLogic12 _ _ fact292 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact294 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic88 _ _ Shared01.fact69 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact295 : ¬(Countable (sp7)) :=
  propLogic12 _ _ fact294 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact296 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic78 _ _ Shared01.fact44 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact297 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic78 _ _ Shared01.fact80 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact298 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic77 _ _ Shared01.fact73 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact299 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ Shared01.fact54 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact300 : FirstCountableTopology (sp7) :=
  propLogic78 _ _ Shared01.fact55 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact301 : FrechetUrysohnSpace (sp7) :=
  propLogic7 _ _ fact300 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact302 : SequentialSpace (sp7) :=
  propLogic78 _ _ Shared01.fact57 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact303 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic152 _ _ _ _ Shared01.fact45 Shared01.fact46 Shared01.fact58 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact304 : TopologyByExample.RadialSpace (sp7) :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact305 : SeqCompactSpace (sp7) :=
  propLogic78 _ _ Shared01.fact77 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact306 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h674 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic91 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact307 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic88 _ _ fact174 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact308 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic88 _ _ Shared01.fact74 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact309 : T2Space (sp7) :=
  propLogic7 _ _ Shared01.fact46 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact310 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic69 _ _ Shared01.fact74 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact311 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic4 _ _ _ fact309 fact310 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact312 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic88 _ _ Shared01.fact70 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact313 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h689 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic71 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact314 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h692 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic71 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact315 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h696 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic71 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact316 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic12 _ _ fact315 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp7)))
private theorem fact317 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic77 _ _ Shared01.fact67 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact318 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp7)))
private theorem fact319 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic78 _ _ Shared01.fact50 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact320 : TopologyByExample.CorsonCompactSpace (sp7) :=
  propLogic78 _ _ Shared01.fact51 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact321 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact322 : PreconnectedSpace (sp7) :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact323 : CompactSpace (sp7) :=
  have _h712 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic7 _ _ Shared01.fact45 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.ConcentricCircles)))
private theorem fact324 : ¬(Countable TopologyByExample.CompactUncountableStar) :=
  propLogic12 _ _ fact132 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact325 : ¬(PreirreducibleSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)))
private theorem fact326 : ¬(ExtremallyDisconnected TopologyByExample.CompactUncountableStar) :=
  propLogic22 _ _ _ fact277 fact325 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactUncountableStar)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := by
  have h721 : (CompactSpace TopologyByExample.CompactUncountableStar) → (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) → (FirstCountableTopology TopologyByExample.CompactUncountableStar) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactUncountableStar
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.CompactUncountableStar := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
  have h720 : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := propLogic46 (CompactSpace TopologyByExample.CompactUncountableStar) (FirstCountableTopology TopologyByExample.CompactUncountableStar) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) fact124 fact137 fact135 h721
  exact h720
-- 0000000001101100000000000000: sum(compact-supercontinuum-star, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13824 : Nat).testBit i.val) :=
  Core.mk_realises 13824 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_true fact9) (dec_true fact10) (dec_false fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact28, fact29⟩, realises4⟩
-- 0011000001101100000000000000: product(concentric-circles, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact39, fact40, fact41, fact38, fact42, fact43, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (13836 : Nat).testBit i.val) :=
  Core.mk_realises 13836 (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_true fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact39) (dec_true fact40) (dec_true fact41) (dec_false fact38) (dec_true fact42) (dec_true fact43) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (13836 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact59, fact44⟩, realises5⟩
-- 0000000011111100000000000010: product(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact69, fact70, fact71, fact72, fact73, fact74, fact76, fact77, fact79, fact78, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact68, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67124992 : Nat).testBit i.val) :=
  Core.mk_realises 67124992 (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_false fact76) (dec_false fact77) (dec_false fact79) (dec_false fact78) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact68) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67124992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact89, fact75⟩, realises96⟩
-- 0000000011111100110000000010: sum(compact-supercontinuum-star, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (¬(Finite ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  Core.mk_realises 67321600 (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_true fact99) (dec_true fact100) (dec_true fact101) (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67321600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact118, fact119⟩, realises99⟩
-- 0011000011111100110000000110: sum(circle, compact-uncountable-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(Finite ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), @OrderTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) := ⟨fact120, fact121, fact123, fact127, fact130, fact133, fact134, fact136, fact139, fact141, fact143, fact145, fact148, fact149, fact152, fact153, fact154, fact155, fact157, fact158, fact159, fact160, fact161, fact162, fact164, fact166, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  Core.mk_realises 100876044 (dec_false fact120) (dec_false fact121) (dec_true fact123) (dec_true fact127) (dec_false fact130) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_true fact139) (dec_true fact141) (dec_true fact143) (dec_true fact145) (dec_true fact148) (dec_true fact149) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_true fact155) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact164) (dec_true fact166) (dec_true fact168) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), inferInstance, ⟨fact170, fact171⟩, realises112⟩
-- 0011000111111100110000000110: concentric-circles
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(Finite TopologyByExample.ConcentricCircles)) ∧ (¬(Countable TopologyByExample.ConcentricCircles)) ∧ (Cardinal.mk TopologyByExample.ConcentricCircles ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConcentricCircles) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConcentricCircles) ∧ (FrechetUrysohnSpace TopologyByExample.ConcentricCircles) ∧ (SequentialSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConcentricCircles) ∧ (SeqCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConcentricCircles) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConcentricCircles)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles) ∧ (CompletelyNormalSpace TopologyByExample.ConcentricCircles) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConcentricCircles)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConcentricCircles)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConcentricCircles)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConcentricCircles)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConcentricCircles) ∧ (¬(PreconnectedSpace TopologyByExample.ConcentricCircles)) := ⟨Shared01.fact67, Shared01.fact53, Shared01.fact44, Shared01.fact80, Shared01.fact73, Shared01.fact69, Shared01.fact54, Shared01.fact55, Shared01.fact56, Shared01.fact57, Shared01.fact58, fact172, Shared01.fact77, Shared01.fact65, fact174, Shared01.fact74, fact175, fact173, Shared01.fact70, Shared01.fact76, Shared01.fact81, Shared01.fact63, Shared01.fact66, Shared01.fact52, Shared01.fact60, Shared01.fact50, Shared01.fact51, Shared01.fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow (TopologyByExample.ConcentricCircles) = (fun i ↦ (100876172 : Nat).testBit i.val) :=
  Core.mk_realises 100876172 (dec_false Shared01.fact67) (dec_false Shared01.fact53) (dec_true Shared01.fact44) (dec_true Shared01.fact80) (dec_false Shared01.fact73) (dec_false Shared01.fact69) (dec_false Shared01.fact54) (dec_true Shared01.fact55) (dec_true Shared01.fact56) (dec_true Shared01.fact57) (dec_true Shared01.fact58) (dec_true fact172) (dec_true Shared01.fact77) (dec_true Shared01.fact65) (dec_false fact174) (dec_false Shared01.fact74) (dec_true fact175) (dec_true fact173) (dec_false Shared01.fact70) (dec_false Shared01.fact76) (dec_false Shared01.fact81) (dec_false Shared01.fact63) (dec_false Shared01.fact66) (dec_false Shared01.fact52) (dec_false Shared01.fact60) (dec_true Shared01.fact50) (dec_true Shared01.fact51) (dec_false Shared01.fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876172 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConcentricCircles), inferInstance, ⟨Shared01.fact45, Shared01.fact46⟩, realises113⟩
-- 0000000001101100000000000001: uniform-cone(sum(compact-supercontinuum-star, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact178, fact180, fact181, fact182, fact183, fact179, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact196, fact195, fact197, fact198, fact199, fact201, fact200, fact202, fact203, fact204, fact205, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231552 : Nat).testBit i.val) :=
  Core.mk_realises 134231552 (dec_false fact178) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact179) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_true fact188) (dec_false fact189) (dec_true fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact196) (dec_false fact195) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact201) (dec_false fact200) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.CompactSupercontinuumStar.Space) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact208, fact194⟩, realises133⟩
-- 0000000011111100000000000001: wedge(compact-supercontinuum-star, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) := ⟨fact210, fact212, fact213, fact214, fact215, fact211, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact233, fact234, fact235, fact236, fact237, fact238, fact239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  Core.mk_realises 134233856 (dec_false fact210) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact211) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_true fact220) (dec_true fact221) (dec_true fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), inferInstance, ⟨fact240, fact231⟩, realises139⟩
-- 0011000011111100110000000001: wedge(compact-uncountable-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) := ⟨fact245, fact247, fact248, fact249, fact250, fact246, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact261, fact262, fact263, fact264, fact265, fact266, fact269, fact273, fact281, fact284, fact285, fact286, fact287, fact288, fact289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  Core.mk_realises 134430476 (dec_false fact245) (dec_false fact247) (dec_true fact248) (dec_true fact249) (dec_false fact250) (dec_false fact246) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_true fact254) (dec_true fact255) (dec_true fact256) (dec_true fact257) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266) (dec_false fact269) (dec_false fact273) (dec_false fact281) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact290, fact274⟩, realises153⟩
-- 0011000111111100000000000111: uniform-cone(concentric-circles)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles))) := ⟨fact293, fact295, fact296, fact297, fact298, fact294, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact311, fact310, fact312, fact313, fact314, fact316, fact315, fact317, fact318, fact319, fact320, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)) = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  Core.mk_realises 234897292 (dec_false fact293) (dec_false fact295) (dec_true fact296) (dec_true fact297) (dec_false fact298) (dec_false fact294) (dec_false fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact311) (dec_false fact310) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact316) (dec_false fact315) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_true fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897292 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.ConcentricCircles)), inferInstance, ⟨fact323, fact309⟩, realises169⟩
-- 0011000011111100110000000111: compact-uncountable-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(Finite TopologyByExample.CompactUncountableStar)) ∧ (¬(Countable TopologyByExample.CompactUncountableStar)) ∧ (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.CompactUncountableStar)) ∧ (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) ∧ (SequentialSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar) ∧ (SeqCompactSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) ∧ (CompletelyNormalSpace TopologyByExample.CompactUncountableStar) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(ExtremallyDisconnected TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar) ∧ (PreconnectedSpace TopologyByExample.CompactUncountableStar) := ⟨fact282, fact324, fact122, fact126, fact129, fact132, fact131, fact135, fact138, fact140, fact142, fact144, fact147, fact260, fact151, fact128, fact137, fact150, fact156, fact268, fact272, fact326, fact283, fact327, fact163, fact165, fact167, fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow (TopologyByExample.CompactUncountableStar) = (fun i ↦ (235093772 : Nat).testBit i.val) :=
  Core.mk_realises 235093772 (dec_false fact282) (dec_false fact324) (dec_true fact122) (dec_true fact126) (dec_false fact129) (dec_false fact132) (dec_false fact131) (dec_false fact135) (dec_true fact138) (dec_true fact140) (dec_true fact142) (dec_true fact144) (dec_true fact147) (dec_true fact260) (dec_false fact151) (dec_false fact128) (dec_true fact137) (dec_true fact150) (dec_false fact156) (dec_false fact268) (dec_false fact272) (dec_false fact326) (dec_false fact283) (dec_false fact327) (dec_false fact163) (dec_true fact165) (dec_true fact167) (dec_true fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093772 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactUncountableStar), inferInstance, ⟨fact124, fact125⟩, realises171⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
