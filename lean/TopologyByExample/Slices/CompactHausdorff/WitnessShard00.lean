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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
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
  propLogic98 _ _ _ Shared02.fact26 («conditional_rule.sum-finite» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1 : ¬(Countable (sp0)) :=
  propLogic98 _ _ _ Shared02.fact16 («conditional_rule.sum-countable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared02.fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic98 _ _ _ Shared02.fact5 («conditional_rule.sum-weight-at-most-c» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact33 («conditional_rule.sum-metrizable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact31 («conditional_rule.sum-separable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared02.fact17 («conditional_rule.sum-countable-chain-condition» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7 : ¬(FirstCountableTopology (sp0)) :=
  propLogic98 _ _ _ Shared02.fact28 («conditional_rule.sum-first-countable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h20 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h22 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h22
private theorem fact10 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  have _h21 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h23 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic99 _ _ _ Shared02.fact308 («conditional_rule.product-radial-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic9 _ _ fact10 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact12 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic100 _ _ _ fact11 («conditional_rule.sum-frechet-urysohn» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : SequentialSpace (sp4) :=
  propLogic101 _ _ _ _ _ _ _ _ _ Shared03.fact6 Shared03.fact33 Shared03.fact45 Shared02.fact302 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact14 : SequentialSpace (sp0) :=
  propLogic102 _ _ _ fact13 Shared02.fact19 («conditional_rule.sum-sequential» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic103 _ _ _ _ _ _ _ Shared03.fact6 Shared03.fact33 Shared03.fact27 Shared02.fact303 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact16 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic102 _ _ _ fact15 Shared02.fact20 («conditional_rule.sum-countable-tightness» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic100 _ _ _ fact10 («conditional_rule.sum-radial» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : SeqCompactSpace (sp4) :=
  propLogic24 _ _ _ Shared03.fact59 Shared02.fact312 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact19 : SeqCompactSpace (sp0) :=
  propLogic102 _ _ _ fact18 Shared02.fact37 («conditional_rule.sum-sequentially-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic104 _ _ _ Shared02.fact30 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact21 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic41 _ _ fact15 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp4)))
private theorem fact22 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic105 _ _ _ fact21 Shared02.fact15 («conditional_rule.sum-contains-beta-nat» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact35 («conditional_rule.sum-perfectly-normal» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact24 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h51 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h52 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic99 _ _ _ Shared00.fact160 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact25 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic100 _ _ _ fact24 («conditional_rule.sum-hereditarily-paracompact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : ¬(CompletelyNormalSpace (sp4)) :=
  have _h57 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  propLogic10 _ _ Shared00.fact134 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact27 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic100 _ _ _ fact26 («conditional_rule.sum-completely-normal» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact32 («conditional_rule.sum-hereditarily-separable» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h64 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h65 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic100 _ _ _ Shared03.fact58 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact30 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic100 _ _ _ fact29 («conditional_rule.sum-scattered» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact31 : ZeroDimensionalSpace (sp4) :=
  propLogic24 _ _ _ Shared03.fact61 Shared00.fact166 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact32 : ZeroDimensionalSpace (sp0) :=
  propLogic102 _ _ _ fact31 Shared02.fact11 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact33 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic98 _ _ _ Shared02.fact25 («conditional_rule.sum-extremally-disconnected» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact27 («conditional_rule.sum-f-space» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact35 : CompactSpace (sp4) :=
  propLogic24 _ _ _ Shared03.fact6 Shared02.fact296 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact36 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic106 _ _ _ _ _ fact35 Shared02.fact3 Shared02.fact34 («conditional_rule.sum-linearly-orderable-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact23 («conditional_rule.sum-dyadic» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact38 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h84 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h85 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic98 _ _ _ Shared00.fact152 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact39 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic100 _ _ _ fact38 («conditional_rule.sum-eberlein-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h90 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h91 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic98 _ _ _ Shared00.fact145 («conditional_rule.product-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact41 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic100 _ _ _ fact40 («conditional_rule.sum-corson-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty (sp4) := by
  have h96 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h96
  have h97 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  let : Nonempty TopologyByExample.FranklinCompact.Space := h97
  have h95 : Nonempty (sp4) := inferInstance
  exact h95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h99 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h99
private theorem fact44 : ¬(PreconnectedSpace (sp0)) :=
  have _h98 : Nonempty (sp4) := condition42
  have _h100 : Nonempty TopologyByExample.FortTwoToC.Space := condition43
  propLogic92 _ («conditional_rule.sum-not-connected» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : CompactSpace (sp0) :=
  propLogic102 _ _ _ fact35 Shared02.fact3 («conditional_rule.sum-compact» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : T2Space (sp4) :=
  propLogic24 _ _ _ Shared03.fact33 Shared02.fact301 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact47 : T2Space (sp0) :=
  propLogic102 _ _ _ fact46 Shared02.fact4 («conditional_rule.sum-t2» (X := (sp4)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Finite (sp4)) :=
  have _h109 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h110 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic100 _ _ _ Shared03.fact44 («conditional_rule.product-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact49 : ¬(Countable (sp4)) :=
  have _h113 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h114 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic100 _ _ _ Shared03.fact20 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact50 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic24 _ _ _ Shared03.fact2 Shared02.fact294 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact51 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic24 _ _ _ Shared03.fact60 Shared02.fact315 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact52 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h121 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h122 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic100 _ _ _ Shared03.fact52 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact53 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h125 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic10 _ _ Shared03.fact47 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact54 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h128 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic10 _ _ Shared03.fact21 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact55 : ¬(FirstCountableTopology (sp4)) :=
  have _h131 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  propLogic10 _ _ Shared02.fact306 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact56 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h134 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h135 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic107 _ _ _ Shared03.fact42 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact57 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h138 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic10 _ _ Shared03.fact53 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact58 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h141 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h142 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic108 _ _ _ Shared03.fact48 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact59 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h145 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic10 _ _ Shared03.fact40 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact60 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h148 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h149 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic108 _ _ _ Shared03.fact43 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact61 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h152 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h153 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic109 _ _ _ _ _ Shared03.fact6 Shared03.fact51 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact62 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h156 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h157 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic100 _ _ _ Shared03.fact28 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact63 : ¬(PreconnectedSpace (sp4)) :=
  have _h160 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h161 : Nonempty TopologyByExample.FranklinCompact.Space := condition9
  propLogic100 _ _ _ Shared03.fact15 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition64 : Nonempty (ℕ → Bool) := by
  have h164 : Nonempty (ℕ → Bool) := inferInstance
  exact h164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition65 : Nonempty (sp6) := by
  have h167 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h167
  have h166 : Nonempty (sp6) := inferInstance
  exact h166
private theorem fact66 : ¬(Finite (sp3)) :=
  have _h165 : Nonempty (ℕ → Bool) := condition64
  have _h168 : Nonempty (sp6) := condition65
  propLogic110 _ _ _ Shared03.fact37 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact67 : ¬(Countable (sp3)) :=
  have _h171 : Nonempty (ℕ → Bool) := condition64
  have _h172 : Nonempty (sp6) := condition65
  propLogic110 _ _ _ Shared03.fact19 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact68 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic102 _ _ _ Shared03.fact2 Shared03.fact325 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact69 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic111 _ _ _ Shared03.fact1 fact68 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp6)) (h1 := h1) (h2 := h2))
private theorem fact70 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic102 _ _ _ Shared03.fact60 Shared00.fact130 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact71 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic111 _ _ _ Shared02.fact276 fact70 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact72 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic100 _ _ _ Shared03.fact52 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact73 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h185 : Nonempty (ℕ → Bool) := condition64
  have _h186 : Nonempty (sp6) := condition65
  propLogic112 _ _ _ fact72 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact74 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic100 _ _ _ Shared03.fact47 («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact75 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h191 : Nonempty (ℕ → Bool) := condition64
  propLogic49 _ _ fact74 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact76 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ Shared03.fact21 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact77 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h196 : Nonempty (ℕ → Bool) := condition64
  propLogic49 _ _ fact76 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact78 : FirstCountableTopology (sp6) :=
  propLogic102 _ _ _ Shared03.fact45 Shared03.fact308 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact79 : FirstCountableTopology (sp3) :=
  propLogic111 _ _ _ Shared02.fact242 fact78 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact80 : FrechetUrysohnSpace (sp3) :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)))
private theorem fact81 : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ Shared00.fact49 («conditional_rule.alexandroff-duplicate-sequential» (X := (ℕ → Bool)))
private theorem fact82 : SequentialSpace (sp6) :=
  propLogic102 _ _ _ fact81 Shared03.fact345 («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact83 : SequentialSpace (sp3) :=
  propLogic113 _ _ _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact32 Shared02.fact242 fact82 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact84 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic102 _ _ _ Shared03.fact27 Shared00.fact109 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact85 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic114 _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact32 Shared03.fact26 fact84 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact86 : TopologyByExample.RadialSpace (sp3) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact87 : SeqCompactSpace (sp6) :=
  propLogic102 _ _ _ Shared03.fact59 Shared03.fact347 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact88 : SeqCompactSpace (sp3) :=
  propLogic111 _ _ _ Shared03.fact36 fact87 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact89 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h221 : Nonempty (ℕ → Bool) := condition64
  have _h222 : Nonempty (sp6) := condition65
  propLogic115 _ _ _ Shared03.fact41 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact90 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic41 _ _ fact85 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp3)))
private theorem fact91 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic100 _ _ _ Shared03.fact53 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact92 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h229 : Nonempty (ℕ → Bool) := condition64
  propLogic49 _ _ fact91 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact93 : T2Space (sp6) :=
  propLogic102 _ _ _ Shared03.fact33 Shared03.fact313 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact94 : T2Space (sp3) :=
  propLogic111 _ _ _ Shared03.fact32 fact93 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact95 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic39 _ _ _ _ _ _ _ _ _ fact91 Shared02.fact238 Shared02.fact242 Shared02.fact244 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact96 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic29 _ _ _ fact94 fact95 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact97 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic100 _ _ _ Shared03.fact48 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact98 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h242 : Nonempty (ℕ → Bool) := condition64
  have _h243 : Nonempty (sp6) := condition65
  propLogic116 _ _ _ fact97 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact99 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h246 : Nonempty (ℕ → Bool) := condition64
  have _h247 : Nonempty (sp6) := condition65
  propLogic110 _ _ _ Shared03.fact57 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact100 : ZeroDimensionalSpace (sp6) :=
  propLogic102 _ _ _ Shared03.fact61 Shared00.fact131 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact101 : ZeroDimensionalSpace (sp3) :=
  propLogic111 _ _ _ Shared02.fact279 fact100 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact102 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h254 : Nonempty (sp6) := condition65
  propLogic10 _ _ Shared00.fact34 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact103 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h257 : Nonempty (ℕ → Bool) := condition64
  have _h258 : Nonempty (sp6) := condition65
  propLogic117 _ _ _ Shared00.fact35 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact104 : CompactSpace (sp6) :=
  propLogic102 _ _ _ Shared03.fact6 Shared03.fact304 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact105 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ Shared03.fact6 Shared03.fact304 Shared03.fact51 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact106 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h265 : Nonempty (ℕ → Bool) := condition64
  have _h266 : Nonempty (sp6) := condition65
  propLogic119 _ _ _ _ _ fact104 fact105 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact107 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic100 _ _ _ Shared03.fact28 («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact108 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h271 : Nonempty (ℕ → Bool) := condition64
  have _h272 : Nonempty (sp6) := condition65
  propLogic112 _ _ _ fact107 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact109 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact334 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact110 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h277 : Nonempty (ℕ → Bool) := condition64
  have _h278 : Nonempty (sp6) := condition65
  propLogic112 _ _ _ fact109 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact111 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact330 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact112 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h283 : Nonempty (ℕ → Bool) := condition64
  have _h284 : Nonempty (sp6) := condition65
  propLogic112 _ _ _ fact111 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact113 : ¬(PreconnectedSpace (sp3)) :=
  have _h287 : Nonempty (ℕ → Bool) := condition64
  have _h288 : Nonempty (sp6) := condition65
  propLogic110 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact114 : CompactSpace (sp3) :=
  propLogic111 _ _ _ Shared03.fact5 fact104 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact115 : ¬(Finite (sp5)) :=
  propLogic44 _ _ _ Shared03.fact44 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact116 : ¬(Countable (sp5)) :=
  propLogic44 _ _ _ Shared03.fact20 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact117 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic120 _ _ _ Shared03.fact2 Shared01.fact169 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact118 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic120 _ _ _ Shared03.fact60 Shared01.fact223 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact119 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact52 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact120 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact47 («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact121 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic44 _ _ _ Shared03.fact21 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact122 : ¬(FirstCountableTopology (sp5)) :=
  propLogic36 _ _ _ Shared01.fact192 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact123 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact179 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact124 : ¬(SequentialSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact178 («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact125 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact193 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact126 : TopologyByExample.RadialSpace (sp5) :=
  propLogic120 _ _ _ Shared03.fact55 Shared01.fact216 («conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact127 : SeqCompactSpace (sp5) :=
  propLogic120 _ _ _ Shared03.fact59 Shared01.fact220 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact128 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic121 _ _ _ Shared03.fact42 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact129 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic122 _ _ _ Shared03.fact16 Shared01.fact177 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact130 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact53 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact131 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact210 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact132 : CompletelyNormalSpace (sp5) :=
  propLogic120 _ _ _ Shared03.fact9 Shared01.fact175 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact133 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact48 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact134 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact58 («conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact135 : ZeroDimensionalSpace (sp5) :=
  propLogic120 _ _ _ Shared03.fact61 Shared01.fact226 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact136 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic44 _ _ _ Shared03.fact40 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact137 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact43 («conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact138 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic123 _ _ _ _ _ Shared03.fact6 Shared01.fact170 Shared03.fact51 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact139 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact28 («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact140 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact195 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact141 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact180 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition142 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h348 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h348
private theorem fact143 : ¬(PreconnectedSpace (sp5)) :=
  have _h347 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h349 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition142
  propLogic92 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact144 : CompactSpace (sp5) :=
  propLogic120 _ _ _ Shared03.fact6 Shared01.fact170 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact145 : T2Space (sp5) :=
  propLogic120 _ _ _ Shared03.fact33 Shared01.fact203 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact146 : ¬(Finite (sp6)) :=
  propLogic100 _ _ _ Shared03.fact44 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact147 : ¬(Countable (sp6)) :=
  propLogic100 _ _ _ Shared03.fact20 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact148 : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic2 _ _ Shared03.fact45 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact149 : FrechetUrysohnSpace (sp6) :=
  propLogic102 _ _ _ fact148 Shared03.fact344 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact150 : TopologyByExample.RadialSpace (sp6) :=
  propLogic102 _ _ _ Shared03.fact55 Shared00.fact125 («conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact151 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic107 _ _ _ Shared03.fact42 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact152 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic105 _ _ _ Shared03.fact16 Shared03.fact326 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact153 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
private theorem fact154 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic102 _ _ _ fact153 Shared03.fact309 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact155 : CompletelyNormalSpace (sp6) :=
  propLogic102 _ _ _ Shared03.fact9 Shared00.fact94 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact156 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic100 _ _ _ Shared03.fact58 («conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact157 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic100 _ _ _ Shared03.fact40 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact158 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic100 _ _ _ Shared03.fact43 («conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition159 : Nonempty TopologyByExample.DoubleArrow := by
  have h381 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h381
private theorem fact160 : ¬(PreconnectedSpace (sp6)) :=
  have _h380 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h382 : Nonempty TopologyByExample.DoubleArrow := condition159
  propLogic92 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty TopologyByExample.AlexandroffSquare := by
  have h385 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h385
private theorem fact162 : ¬(Finite (sp8)) :=
  have _h386 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h387 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared01.fact22 («conditional_rule.product-finite» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact163 : ¬(Countable (sp8)) :=
  have _h390 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h391 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared01.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact164 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic24 _ _ _ Shared01.fact2 Shared03.fact1 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)) (h1 := h1) (h2 := h2))
private theorem fact165 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic24 _ _ _ Shared01.fact35 Shared02.fact276 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact166 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h398 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h399 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared01.fact31 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact167 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h402 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared01.fact13 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact168 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h405 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared01.fact12 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact169 : ¬(FirstCountableTopology (sp8)) :=
  have _h408 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared01.fact20 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact170 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic24 _ _ _ Shared01.fact11 Shared02.fact254 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact171 : FrechetUrysohnSpace (sp8) :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp8)))
private theorem fact172 : SequentialSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ Shared01.fact24 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact173 : SequentialSpace (sp8) :=
  propLogic124 _ _ _ _ _ _ _ _ _ fact172 Shared03.fact5 Shared03.fact32 Shared02.fact242 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact174 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact175 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic103 _ _ _ _ _ _ _ Shared01.fact3 Shared01.fact7 fact174 Shared03.fact26 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact176 : TopologyByExample.RadialSpace (sp8) :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact177 : SeqCompactSpace (sp8) :=
  propLogic24 _ _ _ Shared01.fact8 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact178 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h427 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h428 : Nonempty (ℕ → Bool) := condition64
  propLogic107 _ _ _ Shared01.fact25 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact179 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic41 _ _ fact175 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp8)))
private theorem fact180 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h433 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared01.fact28 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact181 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  have _h436 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h437 : Nonempty (ℕ → Bool) := condition64
  propLogic108 _ _ _ Shared01.fact26 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact182 : ¬(CompletelyNormalSpace (sp8)) :=
  have _h440 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared01.fact4 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact183 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h443 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h444 : Nonempty (ℕ → Bool) := condition64
  propLogic108 _ _ _ Shared01.fact27 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact184 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h447 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h448 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared01.fact34 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h451 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h452 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared01.fact36 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact186 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h455 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared01.fact19 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact187 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h458 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h459 : Nonempty (ℕ → Bool) := condition64
  propLogic108 _ _ _ Shared01.fact23 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact188 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h462 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h463 : Nonempty (ℕ → Bool) := condition64
  propLogic109 _ _ _ _ _ Shared01.fact3 Shared01.fact30 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact189 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h466 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h467 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared01.fact17 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact190 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic24 _ _ _ Shared01.fact10 Shared00.fact31 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact191 : ¬(PreconnectedSpace (sp8)) :=
  have _h472 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  have _h473 : Nonempty (ℕ → Bool) := condition64
  propLogic98 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact192 : CompactSpace (sp8) :=
  propLogic24 _ _ _ Shared01.fact3 Shared03.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact193 : T2Space (sp8) :=
  propLogic24 _ _ _ Shared01.fact7 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffSquare)) (Y := (ℕ → Bool)))
private theorem fact194 : ¬(Finite (sp7)) :=
  have _h480 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h481 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared03.fact44 («conditional_rule.product-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact195 : ¬(Countable (sp7)) :=
  have _h484 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h485 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared03.fact20 («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact196 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic24 _ _ _ Shared03.fact2 Shared03.fact1 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)) (h1 := h1) (h2 := h2))
private theorem fact197 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic24 _ _ _ Shared03.fact60 Shared02.fact276 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact198 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h492 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h493 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared03.fact52 («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact199 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  have _h496 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared03.fact47 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact200 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h499 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared03.fact21 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact201 : FirstCountableTopology (sp7) :=
  propLogic24 _ _ _ Shared03.fact45 Shared02.fact242 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact202 : FrechetUrysohnSpace (sp7) :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp7)))
private theorem fact203 : SequentialSpace (sp7) :=
  propLogic101 _ _ _ _ _ _ _ _ _ Shared03.fact6 Shared03.fact33 Shared03.fact45 Shared00.fact49 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact204 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic103 _ _ _ _ _ _ _ Shared03.fact6 Shared03.fact33 Shared03.fact27 Shared03.fact26 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact205 : TopologyByExample.RadialSpace (sp7) :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7)))
private theorem fact206 : SeqCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact59 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact207 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h514 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h515 : Nonempty (ℕ → Bool) := condition64
  propLogic107 _ _ _ Shared03.fact42 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact208 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic41 _ _ fact204 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp7)))
private theorem fact209 : ¬(PerfectlyNormalSpace (sp7)) :=
  have _h520 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared03.fact53 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact210 : T2Space (sp7) :=
  propLogic24 _ _ _ Shared03.fact33 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact211 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic125 _ _ _ _ _ _ _ _ _ Shared03.fact53 Shared02.fact238 Shared02.fact242 Shared02.fact244 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact212 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic29 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact213 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  have _h529 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h530 : Nonempty (ℕ → Bool) := condition64
  propLogic108 _ _ _ Shared03.fact48 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact214 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h533 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h534 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared03.fact58 («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact215 : ZeroDimensionalSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact61 Shared02.fact279 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact216 : ¬(ExtremallyDisconnected (sp7)) :=
  have _h539 : Nonempty (ℕ → Bool) := condition64
  propLogic10 _ _ Shared03.fact40 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact217 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h542 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h543 : Nonempty (ℕ → Bool) := condition64
  propLogic108 _ _ _ Shared03.fact43 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact218 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h546 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h547 : Nonempty (ℕ → Bool) := condition64
  propLogic109 _ _ _ _ _ Shared03.fact6 Shared03.fact51 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact219 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  have _h550 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h551 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared03.fact28 («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact220 : TopologyByExample.EberleinCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact17 Shared00.fact31 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact221 : TopologyByExample.CorsonCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact18 Shared02.fact254 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact222 : ¬(PreconnectedSpace (sp7)) :=
  have _h558 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition8
  have _h559 : Nonempty (ℕ → Bool) := condition64
  propLogic100 _ _ _ Shared03.fact15 («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact223 : CompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact6 Shared03.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact224 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ Shared01.fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact225 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h568 : Nonempty TopologyByExample.AlexandroffSquare := condition161
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact226 : ¬(SecondCountableTopology (sp1)) :=
  propLogic126 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact21 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact227 : ¬(Finite (sp1)) :=
  propLogic9 _ _ fact226 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact228 : ¬(Countable (sp1)) :=
  propLogic127 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact14 («conditional_rule.wedge-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact229 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic128 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact79 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact230 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic129 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact89 Shared01.fact35 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact231 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic126 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact31 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact232 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic126 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact13 («conditional_rule.wedge-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact233 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic127 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact12 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact234 : ¬(FirstCountableTopology (sp1)) :=
  propLogic127 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact20 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact235 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic128 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact104 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact236 : ¬(SequentialSpace (sp1)) :=
  propLogic130 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact103 («conditional_rule.wedge-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact237 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic128 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact94 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact238 : TopologyByExample.RadialSpace (sp1) :=
  propLogic129 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact109 Shared01.fact32 («conditional_rule.wedge-radial» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact239 : SeqCompactSpace (sp1) :=
  propLogic129 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact116 Shared01.fact8 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact240 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic131 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact25 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact241 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic132 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact88 Shared01.fact9 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact242 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic126 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact28 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact243 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic126 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact26 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact244 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic127 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact4 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact245 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic126 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact27 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact246 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic126 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact34 («conditional_rule.wedge-scattered» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic126 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact36 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact248 : T2Space (sp1) :=
  propLogic129 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact84 Shared01.fact7 («conditional_rule.wedge-t2» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact249 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic21 _ _ _ Shared01.fact6 Shared01.fact16 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact250 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 _ _ fact249 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
private theorem fact251 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic126 _ _ _ _ _ Shared01.fact107 fact225 fact250 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact252 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic15 _ _ _ fact248 fact251 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact253 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic133 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact23 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h625 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h624 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact244 h625
  exact h624
private theorem fact255 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic8 _ _ fact233 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact256 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic128 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact97 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact257 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic128 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact90 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact258 : PreconnectedSpace (sp1) :=
  propLogic134 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact87 Shared01.fact6 («conditional_rule.wedge-connected» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact259 : CompactSpace (sp1) :=
  propLogic134 _ _ _ _ _ Shared01.fact107 fact225 Shared01.fact81 Shared01.fact3 («conditional_rule.wedge-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffSquare)))
private theorem fact260 : ¬(SecondCountableTopology (sp2)) :=
  propLogic135 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact21 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact261 : ¬(Finite (sp2)) :=
  propLogic9 _ _ fact260 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact262 : ¬(Countable (sp2)) :=
  propLogic136 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact14 («conditional_rule.wedge-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact263 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic137 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact2 Shared02.fact93 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact264 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic138 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact35 Shared02.fact132 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact265 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic135 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact31 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact266 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic135 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact13 («conditional_rule.wedge-separable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact267 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic136 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact12 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact268 : ¬(FirstCountableTopology (sp2)) :=
  propLogic136 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact20 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact269 : FrechetUrysohnSpace (sp2) :=
  propLogic137 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact24 Shared02.fact107 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact270 : SequentialSpace (sp2) :=
  propLogic138 _ _ _ _ _ fact225 Shared02.fact122 fact172 Shared02.fact108 («conditional_rule.wedge-sequential» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact271 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic137 _ _ _ _ _ fact225 Shared02.fact122 fact174 Shared02.fact109 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact272 : TopologyByExample.RadialSpace (sp2) :=
  propLogic138 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact32 Shared02.fact129 («conditional_rule.wedge-radial» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact273 : SeqCompactSpace (sp2) :=
  propLogic138 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact8 Shared02.fact131 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact274 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic139 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact25 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact275 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic140 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact9 Shared02.fact98 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact276 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic135 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact28 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact277 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic135 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact26 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact278 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic136 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact4 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact279 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic135 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact27 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact280 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic135 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact34 («conditional_rule.wedge-scattered» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic135 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact36 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact282 : T2Space (sp2) :=
  propLogic138 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact7 Shared02.fact114 («conditional_rule.wedge-t2» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact283 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic135 _ _ _ _ _ fact225 Shared02.fact122 fact250 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact284 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic15 _ _ _ fact282 fact283 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact285 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic141 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact23 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h689 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (CompletelyNormalSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp2))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp2))
  have h688 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact278 h689
  exact h688
private theorem fact287 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic8 _ _ fact267 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact288 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic142 _ _ _ _ _ fact225 Shared02.fact122 Shared02.fact113 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact289 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic142 _ _ _ _ _ fact225 Shared02.fact122 Shared02.fact102 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact290 : PreconnectedSpace (sp2) :=
  propLogic137 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact6 Shared02.fact97 («conditional_rule.wedge-connected» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact291 : CompactSpace (sp2) :=
  propLogic137 _ _ _ _ _ fact225 Shared02.fact122 Shared01.fact3 Shared02.fact94 («conditional_rule.wedge-compact» (X := (TopologyByExample.AlexandroffSquare)) (Y := (TopologyByExample.Helly.Space)))
-- 0000000001101100000010000000: sum(product(alexandroff-duplicate-cantor, franklin-compact), fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(Finite (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.RadialSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact12, fact14, fact16, fact17, fact19, fact20, fact22, fact23, fact25, fact27, fact28, fact30, fact32, fact33, fact34, fact36, fact37, fact39, fact41, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1062400 : Nat).testBit i.val) :=
  Core.mk_realises 1062400 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact12) (dec_true fact14) (dec_true fact16) (dec_false fact17) (dec_true fact19) (dec_true fact20) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_false fact30) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact36) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_false fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062400 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact45, fact47⟩, realises33⟩
-- 0011000001101100000010000000: product(alexandroff-duplicate-cantor, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact11, fact13, fact15, fact10, fact18, fact56, fact21, fact57, fact24, fact26, fact58, fact29, fact31, fact59, fact60, fact61, fact62, fact38, fact40, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  Core.mk_realises 1062412 (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact11) (dec_true fact13) (dec_true fact15) (dec_false fact10) (dec_true fact18) (dec_true fact56) (dec_false fact21) (dec_false fact57) (dec_false fact24) (dec_false fact26) (dec_false fact58) (dec_false fact29) (dec_true fact31) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact38) (dec_false fact40) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062412 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact35, fact46⟩, realises34⟩
-- 0011000111111100000010000000: product(cantor-set, sum(alexandroff-duplicate-cantor, double-arrow))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(Finite ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(Countable ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (Cardinal.mk ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (SequentialSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (SeqCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), @OrderTopology ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) := ⟨fact66, fact67, fact69, fact71, fact73, fact75, fact77, fact79, fact80, fact83, fact85, fact86, fact88, fact89, fact90, fact92, fact96, fact95, fact98, fact99, fact101, fact102, fact103, fact106, fact108, fact110, fact112, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) = (fun i ↦ (1064844 : Nat).testBit i.val) :=
  Core.mk_realises 1064844 (dec_false fact66) (dec_false fact67) (dec_true fact69) (dec_true fact71) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_true fact79) (dec_true fact80) (dec_true fact83) (dec_true fact85) (dec_true fact86) (dec_true fact88) (dec_true fact89) (dec_false fact90) (dec_false fact92) (dec_false fact96) (dec_false fact95) (dec_false fact98) (dec_false fact99) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064844 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), inferInstance, ⟨fact114, fact94⟩, realises42⟩
-- 0011000000011100010010000000: sum(alexandroff-duplicate-cantor, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  Core.mk_realises 1193996 (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact144, fact145⟩, realises55⟩
-- 0011000111111100110010000000: sum(alexandroff-duplicate-cantor, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact146, fact147, fact68, fact70, fact72, fact74, fact76, fact78, fact149, fact82, fact84, fact150, fact87, fact151, fact152, fact91, fact154, fact155, fact97, fact156, fact100, fact157, fact158, fact105, fact107, fact109, fact111, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  Core.mk_realises 1261452 (dec_false fact146) (dec_false fact147) (dec_true fact68) (dec_true fact70) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_true fact78) (dec_true fact149) (dec_true fact82) (dec_true fact84) (dec_true fact150) (dec_true fact87) (dec_true fact151) (dec_false fact152) (dec_false fact91) (dec_true fact154) (dec_true fact155) (dec_false fact97) (dec_false fact156) (dec_true fact100) (dec_false fact157) (dec_false fact158) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261452 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact104, fact93⟩, realises58⟩
-- 0011000011111100000000000110: product(alexandroff-square, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (¬(Finite ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)))) := ⟨fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact171, fact173, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact170, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)) = (fun i ↦ (100679436 : Nat).testBit i.val) :=
  Core.mk_realises 100679436 (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact171) (dec_true fact173) (dec_true fact175) (dec_true fact176) (dec_true fact177) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_true fact170) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679436 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffSquare) × (ℕ → Bool)), inferInstance, ⟨fact192, fact193⟩, realises110⟩
-- 0011000111111100000010000110: product(alexandroff-duplicate-cantor, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) := ⟨fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact212, fact211, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) = (fun i ↦ (101728140 : Nat).testBit i.val) :=
  Core.mk_realises 101728140 (dec_false fact194) (dec_false fact195) (dec_true fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_true fact202) (dec_true fact203) (dec_true fact204) (dec_true fact205) (dec_true fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact212) (dec_false fact211) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_true fact221) (dec_false fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728140 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)), inferInstance, ⟨fact223, fact210⟩, realises117⟩
-- 0011000111111100110010000110: alexandroff-duplicate-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) := ⟨Shared03.fact44, Shared03.fact20, Shared03.fact2, Shared03.fact60, Shared03.fact52, Shared03.fact47, Shared03.fact21, Shared03.fact45, fact148, fact81, Shared03.fact27, Shared03.fact55, Shared03.fact59, Shared03.fact42, Shared03.fact16, Shared03.fact53, fact153, Shared03.fact9, Shared03.fact48, Shared03.fact58, Shared03.fact61, Shared03.fact40, Shared03.fact43, Shared03.fact51, Shared03.fact28, Shared03.fact17, Shared03.fact18, Shared03.fact15⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.AlexandroffDuplicateCantor.Space) = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  Core.mk_realises 101924748 (dec_false Shared03.fact44) (dec_false Shared03.fact20) (dec_true Shared03.fact2) (dec_true Shared03.fact60) (dec_false Shared03.fact52) (dec_false Shared03.fact47) (dec_false Shared03.fact21) (dec_true Shared03.fact45) (dec_true fact148) (dec_true fact81) (dec_true Shared03.fact27) (dec_true Shared03.fact55) (dec_true Shared03.fact59) (dec_true Shared03.fact42) (dec_false Shared03.fact16) (dec_false Shared03.fact53) (dec_true fact153) (dec_true Shared03.fact9) (dec_false Shared03.fact48) (dec_false Shared03.fact58) (dec_true Shared03.fact61) (dec_false Shared03.fact40) (dec_false Shared03.fact43) (dec_false Shared03.fact51) (dec_false Shared03.fact28) (dec_true Shared03.fact17) (dec_true Shared03.fact18) (dec_false Shared03.fact15)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicateCantor.Space), inferInstance, ⟨Shared03.fact6, Shared03.fact33⟩, realises120⟩
-- 0001000000011100000000000001: wedge(connected-lexicographic-cube-kappa, alexandroff-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare))) := ⟨fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact252, fact253, fact254, fact255, fact256, fact257, fact258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)) = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  Core.mk_realises 134232072 (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_true fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.AlexandroffSquare)), inferInstance, ⟨fact259, fact248⟩, realises138⟩
-- 0011000011111100000000000001: wedge(alexandroff-square, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space))) := ⟨fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact284, fact285, fact286, fact287, fact288, fact289, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233868 : Nat).testBit i.val) :=
  Core.mk_realises 134233868 (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233868 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.AlexandroffSquare) (TopologyByExample.Helly.Space)), inferInstance, ⟨fact291, fact282⟩, realises141⟩
-- 0011000011111100000000000111: alexandroff-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(Finite TopologyByExample.AlexandroffSquare)) ∧ (¬(Countable TopologyByExample.AlexandroffSquare)) ∧ (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.AlexandroffSquare)) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) ∧ (SequentialSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) ∧ (SeqCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) ∧ (PreconnectedSpace TopologyByExample.AlexandroffSquare) := ⟨Shared01.fact22, Shared01.fact14, Shared01.fact2, Shared01.fact35, Shared01.fact31, Shared01.fact13, Shared01.fact12, Shared01.fact20, Shared01.fact24, fact172, fact174, Shared01.fact32, Shared01.fact8, Shared01.fact25, Shared01.fact9, Shared01.fact28, Shared01.fact26, Shared01.fact4, Shared01.fact27, Shared01.fact34, Shared01.fact36, Shared01.fact19, Shared01.fact23, Shared01.fact30, Shared01.fact17, Shared01.fact10, Shared01.fact11, Shared01.fact6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow (TopologyByExample.AlexandroffSquare) = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  Core.mk_realises 234897164 (dec_false Shared01.fact22) (dec_false Shared01.fact14) (dec_true Shared01.fact2) (dec_true Shared01.fact35) (dec_false Shared01.fact31) (dec_false Shared01.fact13) (dec_false Shared01.fact12) (dec_false Shared01.fact20) (dec_true Shared01.fact24) (dec_true fact172) (dec_true fact174) (dec_true Shared01.fact32) (dec_true Shared01.fact8) (dec_true Shared01.fact25) (dec_false Shared01.fact9) (dec_false Shared01.fact28) (dec_false Shared01.fact26) (dec_false Shared01.fact4) (dec_false Shared01.fact27) (dec_false Shared01.fact34) (dec_false Shared01.fact36) (dec_false Shared01.fact19) (dec_false Shared01.fact23) (dec_false Shared01.fact30) (dec_false Shared01.fact17) (dec_true Shared01.fact10) (dec_true Shared01.fact11) (dec_true Shared01.fact6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffSquare), inferInstance, ⟨Shared01.fact3, Shared01.fact7⟩, realises171⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
