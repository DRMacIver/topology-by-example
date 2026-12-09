/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
import TopologyByExample.Slices.PolishSpaces.WitnessShared01
import TopologyByExample.Slices.PolishSpaces.WitnessShared02
import TopologyByExample.Slices.PolishSpaces.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev sp0 := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))
private noncomputable abbrev sp1 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))
private noncomputable abbrev sp4 := (TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp5 := (ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp6 := (ℕ → Bool) ⊕ (OnePoint (ℕ))
private theorem fact0 : ¬(PreconnectedSpace (sp0)) :=
  have h3 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h3
  have h5 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h5
  have h6 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h6
  have h4 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h4
  have _h2 : Nonempty (sp3) := inferInstance
  have h8 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h8
  have _h7 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h12 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h12
  have h14 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h14
  have h15 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h15
  have h13 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h13
  have _h11 : Nonempty (sp3) := inferInstance
  have h17 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h17
  have _h16 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact2 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h21 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h23 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h23
  have h24 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h24
  have _h22 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic47 _ _ _ Shared00.fact139 («conditional_rule.product-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact3 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic55 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic37 _ _ _ Shared02.fact378 Shared03.fact313 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact6 : BaireSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact7 : T1Space ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic37 _ _ _ Shared01.fact33 Shared03.fact328 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact8 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic47 _ _ _ Shared01.fact44 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact9 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h40 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h42 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h42
  have h43 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h43
  have _h41 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic170 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact144 fact6 fact7 fact8 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact10 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic55 _ _ _ fact9 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact11 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact12 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic37 _ _ _ Shared01.fact55 Shared03.fact329 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact13 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic37 _ _ _ Shared00.fact145 fact12 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact14 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic54 _ _ _ fact13 Shared00.fact378 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact15 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h55 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h57 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h57
  have h58 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h58
  have _h56 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic47 _ _ _ Shared00.fact144 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact16 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic55 _ _ _ fact15 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact17 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h63 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h65 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h65
  have h66 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h66
  have _h64 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic47 _ _ _ Shared00.fact146 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact18 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic55 _ _ _ fact17 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h71 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h73 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h73
  have h74 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h74
  have _h72 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic47 _ _ _ Shared00.fact147 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic55 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h79 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h81 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h81
  have h82 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h82
  have _h80 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic47 _ _ _ Shared00.fact128 («conditional_rule.product-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact22 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic55 _ _ _ fact21 («conditional_rule.sum-scattered» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact23 : ¬(DiscreteTopology (sp3)) :=
  have h88 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h88
  have h89 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h89
  have _h87 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic45 _ _ Shared00.fact129 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact24 : ¬(DiscreteTopology (sp0)) :=
  propLogic55 _ _ _ fact23 («conditional_rule.sum-discrete» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact25 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic57 _ _ _ Shared00.fact373 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact26 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact27 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact28 : ¬(CompactSpace (sp3)) :=
  have _h100 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h102 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h102
  have h103 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h103
  have _h101 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic47 _ _ _ Shared00.fact117 («conditional_rule.product-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact29 : ¬(CompactSpace (sp0)) :=
  propLogic55 _ _ _ fact28 («conditional_rule.sum-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact30 : ¬(LocallyCompactSpace (sp3)) :=
  have _h108 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h110 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h110
  have h111 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h111
  have _h109 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic43 _ _ _ Shared00.fact138 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact31 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic55 _ _ _ fact30 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact32 : ¬(SigmaCompactSpace (sp3)) :=
  have _h116 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h118 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h118
  have h119 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h119
  have _h117 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic47 _ _ _ Shared00.fact116 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact33 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic55 _ _ _ fact32 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact34 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic57 _ _ _ Shared00.fact369 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact35 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic47 _ _ _ Shared00.fact134 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic56 _ _ _ fact35 Shared00.fact365 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact37 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h130 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h130
  have h132 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h132
  have h133 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h133
  have h131 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h131
  have _h129 : Nonempty (sp3) := inferInstance
  have h135 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h135
  have _h134 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  propLogic171 _ _ _ _ _ fact30 Shared00.fact368 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact38 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact37 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact39 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic37 _ _ _ Shared02.fact381 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact40 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic37 _ _ _ Shared00.fact143 fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact41 : TopologyByExample.NowhereLocallyCompactSpace (sp3) :=
  propLogic162 _ _ _ Shared00.fact141 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact42 : TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic37 _ _ _ Shared01.fact42 Shared03.fact325 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact43 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h149 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h151 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h151
  have h152 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h152
  have _h150 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic172 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact119 Shared00.fact127 Shared00.fact135 fact42 fact39 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic173 _ _ _ _ _ _ _ _ _ _ fact40 Shared00.fact376 fact41 Shared00.fact368 fact43 («conditional_rule.sum-nlc-lc-symmetry» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact46 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h159 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h161 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h161
  have h162 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h162
  have _h160 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic43 _ _ _ Shared00.fact142 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact47 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic111 _ _ _ fact46 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact48 : SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic37 _ _ _ Shared02.fact396 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact49 : SecondCountableTopology (sp3) :=
  propLogic37 _ _ _ Shared00.fact127 fact48 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact50 : SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic53 _ _ _ Shared02.fact195 Shared03.fact155 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact51 : SecondCountableTopology (sp0) :=
  propLogic54 _ _ _ fact49 fact50 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact52 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h176 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h178 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h178
  have h179 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h179
  have _h177 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic43 _ _ _ Shared00.fact130 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact53 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic55 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h182 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h165 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact51 fact53 h182
  exact h165
private theorem fact55 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h186 : Nonempty (ℕ → ℕ) := inferInstance
  have _h187 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic46 _ _ _ Shared03.fact323 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h189 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h191 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h191
  have h192 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h192
  have _h190 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic46 _ _ _ fact55 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact57 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic55 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact58 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h198 : Nonempty (ℕ → ℕ) := inferInstance
  have _h199 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic46 _ _ _ Shared03.fact322 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact59 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h201 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h203 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h203
  have h204 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h204
  have _h202 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic46 _ _ _ fact58 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact60 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic55 _ _ _ fact59 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact61 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h210 : Nonempty (ℕ → ℕ) := inferInstance
  have _h211 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic46 _ _ _ Shared03.fact320 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact62 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h213 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h215 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h215
  have h216 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h216
  have _h214 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic46 _ _ _ fact61 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact63 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic55 _ _ _ fact62 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact64 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h222 : Nonempty (ℕ → ℕ) := inferInstance
  have _h223 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic46 _ _ _ Shared03.fact319 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact65 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h225 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h227 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h227
  have h228 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h228
  have _h226 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic46 _ _ _ fact64 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact66 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic55 _ _ _ fact65 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact67 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic37 _ _ _ Shared00.fact118 fact5 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact68 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic54 _ _ _ fact67 Shared00.fact360 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact69 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic54 _ _ _ fact40 Shared00.fact376 («conditional_rule.sum-separable» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact70 : ¬(PreconnectedSpace (sp2)) :=
  have _h238 : Nonempty (ℕ → Bool) := inferInstance
  have h240 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h240
  have h242 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h242
  have h243 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h243
  have h241 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h241
  have _h239 : Nonempty (sp3) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h246 : Nonempty (ℕ → Bool) := inferInstance
  have h248 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h248
  have h250 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h250
  have h251 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h251
  have h249 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h249
  have _h247 : Nonempty (sp3) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact72 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic146 _ _ _ Shared02.fact251 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact73 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic147 _ _ _ fact9 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact75 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact76 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic145 _ _ _ Shared01.fact272 fact13 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact77 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic147 _ _ _ fact15 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact78 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic147 _ _ _ fact17 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic147 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic146 _ _ _ Shared02.fact255 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact81 : ¬(DiscreteTopology (sp2)) :=
  propLogic146 _ _ _ Shared02.fact224 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact82 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic37 _ _ _ Shared01.fact49 Shared03.fact326 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact83 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic37 _ _ _ Shared00.fact140 fact82 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact84 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic145 _ _ _ Shared00.fact53 fact83 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact85 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact86 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact87 : ¬(CompactSpace (sp2)) :=
  propLogic147 _ _ _ fact28 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact88 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic147 _ _ _ fact30 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact89 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic147 _ _ _ fact32 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact90 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic146 _ _ _ Shared02.fact368 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact91 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic174 _ _ _ Shared02.fact236 fact35 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact92 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h294 : Nonempty (ℕ → Bool) := inferInstance
  have h296 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h296
  have h298 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h298
  have h299 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h299
  have h297 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h297
  have _h295 : Nonempty (sp3) := inferInstance
  propLogic160 _ _ _ _ _ Shared02.fact200 fact15 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact94 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic175 _ _ _ _ _ _ _ _ _ _ Shared02.fact202 fact40 Shared02.fact247 fact41 fact43 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact95 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact96 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic169 _ _ _ Shared01.fact257 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact97 : SecondCountableTopology (sp2) :=
  propLogic145 _ _ _ Shared02.fact195 fact49 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact98 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic147 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h314 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h309 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact97 fact98 h314
  exact h309
private theorem fact100 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic147 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact101 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic147 _ _ _ fact59 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact102 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic147 _ _ _ fact62 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact103 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic147 _ _ _ fact65 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic145 _ _ _ Shared02.fact181 fact67 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact105 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic145 _ _ _ Shared02.fact202 fact40 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact106 : ¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h329 : Nonempty (ℕ → ℕ) := inferInstance
  have _h330 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic47 _ _ _ Shared01.fact13 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact107 : ¬(PreconnectedSpace (sp3)) :=
  have _h332 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h334 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h334
  have h335 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h335
  have _h333 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic41 _ _ _ fact106 («conditional_rule.product-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact108 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h338 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h340 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h340
  have h341 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h341
  have _h339 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic47 _ _ _ Shared00.fact125 («conditional_rule.product-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact109 : ¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h346 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic45 _ _ Shared02.fact391 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact110 : ¬(Subsingleton ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic5 _ _ fact109 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact111 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic132 _ _ _ Shared00.fact133 fact110 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact112 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact113 : ¬(ContractibleSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact126 («conditional_rule.product-contractible» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact114 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic43 _ _ _ Shared01.fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact115 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic46 _ _ _ fact114 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact116 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h359 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h361 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h361
  have h362 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h362
  have _h360 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic176 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact119 Shared00.fact135 fact42 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact117 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact118 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact117 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h369 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h368 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact49 fact52 h369
  exact h368
private theorem fact120 : ¬(PreconnectedSpace (sp1)) :=
  have h373 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h373
  have h372 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h373
    exact (inferInstance))
  let : Nonempty ℕ := h372
  have _h371 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have h375 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h375
  have h377 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h377
  have h378 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h378
  have h376 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h376
  have _h374 : Nonempty (sp3) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact121 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h383 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h383
  have h382 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h383
    exact (inferInstance))
  let : Nonempty ℕ := h382
  have _h381 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have h385 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h385
  have h387 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h387
  have h388 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h388
  have h386 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h386
  have _h384 : Nonempty (sp3) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact122 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic57 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact123 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact124 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic57 _ _ _ fact9 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact125 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact124 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact126 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic54 _ _ _ Shared00.fact463 fact13 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact127 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic57 _ _ _ fact15 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact128 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic57 _ _ _ fact17 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact129 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic57 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact130 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic57 _ _ _ fact21 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact131 : ¬(DiscreteTopology (sp1)) :=
  propLogic57 _ _ _ fact23 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact132 : TopologyByExample.PunctiformSpace (sp1) :=
  propLogic54 _ _ _ Shared00.fact449 fact83 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact133 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact134 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact120 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact135 : ¬(CompactSpace (sp1)) :=
  propLogic57 _ _ _ fact28 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact136 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic57 _ _ _ fact30 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact137 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic57 _ _ _ fact32 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact138 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact442 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact139 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic152 _ _ _ Shared00.fact430 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact140 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h429 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h429
  have h428 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h429
    exact (inferInstance))
  let : Nonempty ℕ := h428
  have _h427 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have h431 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h431
  have h433 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h433
  have h434 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h434
  have h432 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h432
  have _h430 : Nonempty (sp3) := inferInstance
  propLogic177 _ _ _ _ _ Shared00.fact459 fact15 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact141 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact140 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact142 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic178 _ _ _ _ _ _ _ Shared00.fact452 fact49 Shared00.fact450 Shared00.fact420 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact143 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact144 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic113 _ _ _ fact46 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact145 : SecondCountableTopology (sp1) :=
  propLogic54 _ _ _ Shared00.fact452 fact49 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact146 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic57 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h449 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h444 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact145 fact146 h449
  exact h444
private theorem fact148 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic57 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact149 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic57 _ _ _ fact59 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact150 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic57 _ _ _ fact62 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact151 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic57 _ _ _ fact65 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic54 _ _ _ Shared00.fact411 fact67 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact153 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic54 _ _ _ Shared00.fact455 fact40 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact154 : ¬(PreconnectedSpace (sp4)) :=
  have _h463 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  have h466 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h466
  have h465 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h466
    exact (inferInstance))
  let : Nonempty ℕ := h465
  have _h464 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact155 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h469 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  have h472 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h472
  have h471 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h472
    exact (inferInstance))
  let : Nonempty ℕ := h471
  have _h470 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact156 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact157 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact158 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
private theorem fact159 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact160 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic69 _ _ _ fact157 fact159 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
private theorem fact161 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic146 _ _ _ fact160 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact162 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact163 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact162 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact164 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact165 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic145 _ _ _ fact164 Shared00.fact463 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact166 : TotallyDisconnectedSpace (sp4) :=
  propLogic145 _ _ _ fact157 Shared00.fact459 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact167 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic179 _ _ _ Shared02.fact29 Shared03.fact81 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact168 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic32 _ _ _ fact167 Shared03.fact120 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
private theorem fact169 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact168 Shared02.fact31 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact170 : TotallySeparatedSpace (sp4) :=
  propLogic145 _ _ _ fact156 fact169 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact171 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic146 _ _ _ fact158 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact172 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact173 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact172 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact174 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic77 _ _ _ fact173 fact158 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact175 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic146 _ _ _ fact174 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact176 : ¬(DiscreteTopology (sp4)) :=
  propLogic146 _ _ _ fact159 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact177 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.CompleteErdos)))
private theorem fact178 : TopologyByExample.PunctiformSpace (sp4) :=
  propLogic145 _ _ _ fact177 Shared00.fact449 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact179 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)))
private theorem fact180 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic145 _ _ _ fact179 Shared00.fact426 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact181 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact182 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact154 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact183 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
private theorem fact184 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact185 : ¬(CompactSpace (sp4)) :=
  propLogic146 _ _ _ fact184 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact186 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
private theorem fact187 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic180 _ _ _ _ fact186 fact157 fact158 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact188 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact189 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic146 _ _ _ fact188 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact190 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic146 _ _ _ fact183 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact191 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic147 _ _ _ Shared00.fact442 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact192 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic148 _ _ _ Shared00.fact430 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact193 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ _ _ fact159 Shared00.fact430 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact194 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact193 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact195 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact196 : SecondCountableTopology TopologyByExample.CompleteErdos :=
  propLogic21 _ _ _ fact173 fact195 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact197 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic168 _ _ _ _ _ _ _ fact196 Shared00.fact452 Shared00.fact450 Shared00.fact420 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact198 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact199 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_rigid
private theorem fact200 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic169 _ _ _ fact199 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact201 : SecondCountableTopology (sp4) :=
  propLogic145 _ _ _ fact196 Shared00.fact452 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact202 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_embeddableInRealLine
private theorem fact203 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic146 _ _ _ fact202 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h557 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h552 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact201 fact203 h557
  exact h552
private theorem fact205 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_dimAtMostOne
private theorem fact206 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic145 _ _ _ fact205 Shared00.fact418 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact207 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact208 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic145 _ _ _ fact207 Shared00.fact423 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact209 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
private theorem fact210 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic22 _ _ _ _ fact207 fact196 fact209 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact211 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic145 _ _ _ fact210 Shared00.fact415 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact212 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
private theorem fact213 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
private theorem fact214 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic19 _ _ _ _ fact196 fact213 fact210 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact215 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic145 _ _ _ fact214 Shared00.fact468 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact216 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic145 _ _ _ fact172 Shared00.fact411 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact217 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic145 _ _ _ fact195 Shared00.fact455 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact218 : ¬(PreconnectedSpace (sp5)) :=
  have _h583 : Nonempty (ℕ → Bool) := inferInstance
  have h586 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h586
  have h585 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h586
    exact (inferInstance))
  let : Nonempty ℕ := h585
  have _h584 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact219 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h589 : Nonempty (ℕ → Bool) := inferInstance
  have h592 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h592
  have h591 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h592
    exact (inferInstance))
  let : Nonempty ℕ := h591
  have _h590 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact220 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic146 _ _ _ Shared02.fact251 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact221 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact222 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact223 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic145 _ _ _ Shared01.fact272 Shared00.fact463 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact224 : TotallyDisconnectedSpace (sp5) :=
  propLogic145 _ _ _ Shared02.fact200 Shared00.fact459 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact225 : TotallySeparatedSpace (sp5) :=
  propLogic145 _ _ _ Shared00.fact65 fact169 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact226 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact167 Shared02.fact29 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact227 : ZeroDimensionalSpace (sp5) :=
  propLogic145 _ _ _ Shared02.fact221 fact226 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact228 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic146 _ _ _ Shared02.fact255 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact229 : ¬(DiscreteTopology (sp5)) :=
  propLogic146 _ _ _ Shared02.fact224 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact230 : TopologyByExample.PunctiformSpace (sp5) :=
  propLogic145 _ _ _ Shared00.fact53 Shared00.fact449 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact231 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic145 _ _ _ Shared00.fact39 Shared00.fact426 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact232 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact233 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact218 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact234 : ¬(CompactSpace (sp5)) :=
  propLogic147 _ _ _ Shared00.fact397 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact235 : LocallyCompactSpace (sp5) :=
  propLogic145 _ _ _ Shared02.fact247 Shared00.fact434 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact236 : SigmaCompactSpace (sp5) :=
  propLogic145 _ _ _ Shared02.fact260 Shared00.fact458 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact237 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic146 _ _ _ Shared02.fact368 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact238 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic148 _ _ _ Shared00.fact430 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact239 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact224 Shared00.fact430 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact240 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact241 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic168 _ _ _ _ _ _ _ Shared02.fact195 Shared00.fact452 Shared00.fact450 Shared00.fact420 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact242 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact243 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic169 _ _ _ Shared01.fact257 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact244 : SecondCountableTopology (sp5) :=
  propLogic145 _ _ _ Shared02.fact195 Shared00.fact452 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact245 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ Shared03.fact109 Shared03.fact108 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact246 : T1Space (sp5) :=
  propLogic145 _ _ _ Shared02.fact231 fact245 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h649 : (ZeroDimensionalSpace (sp5)) → (SecondCountableTopology (sp5)) → (T1Space (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp5
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp5) := h1
      let : SecondCountableTopology (sp5) := h2
      let : T1Space (sp5) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)
    have h642 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic73 (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) (T1Space (sp5)) (ZeroDimensionalSpace (sp5)) fact227 fact244 fact246 h649
    exact h642
private theorem fact248 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ Shared03.fact85 Shared03.fact91 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact249 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic145 _ _ _ Shared02.fact210 fact248 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact250 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic145 _ _ _ Shared00.fact35 Shared00.fact418 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact251 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic145 _ _ _ Shared00.fact36 Shared00.fact423 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact252 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic145 _ _ _ Shared02.fact211 Shared00.fact415 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact253 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic145 _ _ _ Shared00.fact66 Shared00.fact468 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact254 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic145 _ _ _ Shared02.fact181 Shared00.fact411 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact255 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic145 _ _ _ Shared02.fact202 Shared00.fact455 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact256 : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic26 _ _ _ Shared00.fact459 Shared00.fact420 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact257 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic5 _ _ Shared02.fact10 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact258 : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic113 _ _ _ fact257 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact259 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic36 _ _ _ Shared00.fact450 fact258 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact260 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic36 _ _ _ Shared00.fact450 fact258 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact261 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ Shared03.fact77 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact262 : ParacompactSpace ℕ :=
  propLogic2 _ _ Shared03.fact79 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
private theorem fact263 : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact261 fact262 («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact264 : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic101 _ _ _ _ fact263 Shared00.fact450 Shared00.fact397 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact265 : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact259 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact266 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic24 _ _ _ fact248 Shared00.fact397 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact267 : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic182 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact98 Shared02.fact22 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact268 : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact269 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic178 _ _ _ _ _ _ _ Shared03.fact86 Shared03.fact122 Shared03.fact104 Shared03.fact98 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact270 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact271 : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic113 _ _ _ Shared02.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h699 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h698 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic73 (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) fact226 Shared00.fact452 fact245 h699
    exact h698
private theorem fact273 : TotallyDisconnectedSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact200 Shared03.fact110 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact274 : ¬(DiscreteTopology (sp6)) :=
  propLogic47 _ _ _ Shared02.fact224 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact275 : ¬(PreconnectedSpace (sp6)) :=
  propLogic26 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h709 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h708 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic183 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared03.fact84 Shared03.fact78 h709
    exact h708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h710 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint (ℕ)
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h707 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic184 (CompactSpace (OnePoint (ℕ))) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared02.fact176 Shared03.fact77 Shared01.fact203 fact276 h710
    exact h707
private theorem fact278 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic185 _ _ _ Shared03.fact45 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
private theorem fact279 : ¬(LocallyPathConnectedSpace (sp6)) :=
  propLogic47 _ _ _ fact278 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) := by
  have h715 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp6)) → (LocallyPathConnectedSpace (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp6) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp6))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp6))
  have h706 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) := propLogic30 (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (LocallyPathConnectedSpace (sp6)) (TopologyByExample.PathPreconnectedSpace (sp6)) fact277 fact279 h715
  exact h706
private theorem fact281 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic47 _ _ _ Shared02.fact251 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact282 : CompactSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact176 Shared03.fact77 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact283 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ Shared01.fact204 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
private theorem fact284 : NormalSpace (sp6) :=
  propLogic53 _ _ _ fact283 Shared03.fact112 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact285 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic5 _ _ Shared03.fact44 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
private theorem fact286 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic4 _ _ fact285 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
private theorem fact287 : ¬(TopologyByExample.StronglyConnectedSpace (sp6)) :=
  propLogic43 _ _ _ fact286 («conditional_rule.sum-strongly-connected-summands» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact288 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic186 _ _ _ _ fact282 fact284 fact287 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp6)))
private theorem fact289 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact288 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact290 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic53 _ _ _ Shared01.fact272 Shared03.fact121 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact291 : TotallySeparatedSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact65 fact168 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact292 : ZeroDimensionalSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact221 fact167 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact293 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic47 _ _ _ Shared02.fact255 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact294 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact53 Shared03.fact113 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact295 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic53 _ _ _ Shared00.fact39 Shared03.fact102 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact296 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact280 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact297 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact275 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact298 : LocallyCompactSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact247 Shared03.fact107 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact299 : SigmaCompactSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact260 Shared03.fact117 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact300 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic47 _ _ _ Shared02.fact368 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact301 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic87 _ _ _ Shared03.fact106 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact302 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact224 Shared03.fact106 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact303 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact304 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic168 _ _ _ _ _ _ _ Shared02.fact195 Shared03.fact86 Shared03.fact104 Shared03.fact98 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact305 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact306 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic43 _ _ _ Shared01.fact257 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact307 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic53 _ _ _ Shared02.fact210 Shared03.fact85 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact308 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact35 Shared03.fact95 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact309 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact36 Shared03.fact100 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact310 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact211 Shared03.fact93 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact311 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact66 Shared03.fact126 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact312 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact181 Shared03.fact89 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact313 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic53 _ _ _ Shared02.fact202 Shared03.fact116 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact314 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic26 _ _ _ Shared03.fact110 Shared03.fact98 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact315 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogic187 _ _ _ Shared03.fact121 Shared03.fact118 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact316 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic188 _ _ _ _ Shared03.fact77 Shared03.fact83 Shared03.fact118 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact317 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic5 _ _ fact316 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact318 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact315 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact319 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic5 _ _ fact314 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact320 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic69 _ _ _ Shared03.fact104 Shared03.fact98 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact321 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem fact322 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic189 _ _ _ Shared03.fact90 Shared03.fact98 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact323 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic6 _ _ fact321 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (OnePoint (ℕ))))
private theorem fact324 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ Shared02.fact357 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact325 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ fact324 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact326 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared01.fact272 Shared02.fact41 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact327 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared00.fact65 Shared02.fact31 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact328 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared02.fact221 Shared02.fact29 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact329 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared02.fact255 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact330 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared00.fact53 Shared02.fact33 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact331 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared00.fact39 Shared03.fact101 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact332 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h819 : Nonempty (ℕ → Bool) := inferInstance
  have h821 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h821
  have _h820 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h821
    exact (inferInstance))
  propLogic130 _ _ _ Shared02.fact251 Shared02.fact25 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact333 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact332 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact334 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact335 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic43 _ _ _ Shared01.fact257 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h830 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h829 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic73 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact328 Shared02.fact370 Shared02.fact373 h830
    exact h829
private theorem fact337 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared02.fact210 Shared03.fact91 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact338 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared00.fact35 Shared03.fact94 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact339 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared00.fact36 Shared03.fact99 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact340 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared02.fact211 Shared03.fact92 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact341 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared00.fact66 Shared03.fact125 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact342 : ¬(PreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h842 : Nonempty (ℕ → Bool) := inferInstance
  have h844 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h844
  have _h843 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h844
    exact (inferInstance))
  propLogic47 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact343 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h847 : Nonempty (ℕ → Bool) := inferInstance
  have h849 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h849
  have _h848 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h849
    exact (inferInstance))
  propLogic47 _ _ _ Shared00.fact15 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact344 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic132 _ _ _ Shared00.fact59 Shared02.fact9 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact345 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic5 _ _ fact344 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact346 : TotallySeparatedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic37 _ _ _ Shared00.fact65 Shared02.fact31 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact347 : TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic37 _ _ _ Shared00.fact53 Shared02.fact33 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact348 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h860 : Nonempty (ℕ → Bool) := inferInstance
  have h862 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h862
  have _h861 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h862
    exact (inferInstance))
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact39 Shared03.fact84 Shared02.fact32 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact349 : ¬(ContractibleSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact16 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact350 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ))) :=
  propLogic43 _ _ _ Shared00.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact351 : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic37 _ _ _ Shared02.fact235 Shared02.fact23 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact352 : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic37 _ _ _ Shared00.fact5 Shared02.fact4 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact353 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ)) :=
  propLogic37 _ _ _ Shared02.fact367 Shared02.fact3 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact354 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic37 _ _ _ Shared02.fact231 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h877 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h874 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic73 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) Shared01.fact233 Shared01.fact261 fact354 h877
    exact h874
private theorem fact356 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic73 _ _ _ _ Shared01.fact233 Shared01.fact261 fact354 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact357 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogic6 _ _ Shared02.fact10 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ)))
private theorem fact358 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic101 _ _ _ _ fact262 Shared03.fact103 Shared03.fact97 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
-- 0000010000000000000000000000000: sum(product(complete-erdos-dispersion-space, product(baire-space, rsw-space)), sum(cantor-set, pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(PreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact0, fact1, fact3, fact4, fact11, fact14, fact16, fact18, fact20, fact22, fact24, fact25, fact10, fact26, fact27, fact29, fact31, fact33, fact34, fact36, fact37, fact38, fact44, fact45, fact47, fact54, fact53, fact57, fact60, fact63, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (32 : Nat).testBit i.val) :=
  Core.mk_realises 32 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact11) (dec_true fact14) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_false fact22) (dec_false fact24) (dec_false fact25) (dec_false fact10) (dec_false fact26) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_false fact33) (dec_false fact34) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact44) (dec_false fact45) (dec_false fact47) (dec_false fact54) (dec_false fact53) (dec_false fact57) (dec_false fact60) (dec_false fact63) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact68, fact69⟩, realises5⟩
-- 0000010000010000000000000000000: sum(cantor-set, product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact70, fact71, fact72, fact73, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact84, fact74, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact99, fact98, fact100, fact101, fact102, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (2080 : Nat).testBit i.val) :=
  Core.mk_realises 2080 (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact84) (dec_false fact74) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact99) (dec_false fact98) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact104, fact105⟩, realises6⟩
-- 0000010000010000001000000000000: product(complete-erdos-dispersion-space, product(baire-space, rsw-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) := ⟨fact107, fact108, fact2, fact111, fact112, fact13, fact15, fact17, fact19, fact21, fact23, fact83, fact9, fact113, fact115, fact28, fact30, fact32, fact41, fact35, fact116, fact117, fact43, fact118, fact46, fact119, fact52, fact56, fact59, fact62, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) = (fun i ↦ (264224 : Nat).testBit i.val) :=
  Core.mk_realises 264224 (dec_false fact107) (dec_false fact108) (dec_false fact2) (dec_false fact111) (dec_false fact112) (dec_true fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact23) (dec_true fact83) (dec_false fact9) (dec_false fact113) (dec_false fact115) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_true fact41) (dec_false fact35) (dec_false fact116) (dec_false fact117) (dec_false fact43) (dec_false fact118) (dec_false fact46) (dec_false fact119) (dec_false fact52) (dec_false fact56) (dec_false fact59) (dec_false fact62) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), inferInstance, ⟨fact67, fact40⟩, realises22⟩
-- 0000010000010000000100000000000: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact120, fact121, fact122, fact123, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact124, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact147, fact146, fact148, fact149, fact150, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (526368 : Nat).testBit i.val) :=
  Core.mk_realises 526368 (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact124) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact147) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526368 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact152, fact153⟩, realises26⟩
-- 0000011100011000000100000001111: sum(complete-erdos-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact154, fact155, fact161, fact162, fact163, fact165, fact166, fact170, fact171, fact175, fact176, fact178, fact180, fact181, fact182, fact185, fact189, fact190, fact191, fact192, fact193, fact194, fact197, fact198, fact200, fact204, fact203, fact206, fact208, fact211, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  Core.mk_realises 2013796576 (dec_false fact154) (dec_false fact155) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact165) (dec_true fact166) (dec_true fact170) (dec_false fact171) (dec_false fact175) (dec_false fact176) (dec_true fact178) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact185) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact197) (dec_false fact198) (dec_false fact200) (dec_false fact204) (dec_false fact203) (dec_true fact206) (dec_true fact208) (dec_true fact211) (dec_true fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact216, fact217⟩, realises130⟩
-- 0000011110011000110100000111111: sum(cantor-set, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact247, fact249, fact250, fact251, fact252, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  Core.mk_realises 2114656736 (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_true fact236) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact247) (dec_true fact249) (dec_true fact250) (dec_true fact251) (dec_true fact252) (dec_true fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact254, fact255⟩, realises170⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact256, fact259, Shared00.fact440, fact260, fact264, Shared00.fact463, Shared00.fact459, fact169, fact226, Shared00.fact450, Shared00.fact420, Shared00.fact449, Shared00.fact426, fact265, fact266, Shared00.fact397, Shared00.fact434, Shared00.fact458, Shared00.fact442, Shared00.fact430, fact267, fact268, fact269, fact270, fact271, fact272, fact248, Shared00.fact418, Shared00.fact423, Shared00.fact415, Shared00.fact468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact256) (dec_false fact259) (dec_false Shared00.fact440) (dec_false fact260) (dec_false fact264) (dec_true Shared00.fact463) (dec_true Shared00.fact459) (dec_true fact169) (dec_true fact226) (dec_true Shared00.fact450) (dec_false Shared00.fact420) (dec_true Shared00.fact449) (dec_true Shared00.fact426) (dec_false fact265) (dec_false fact266) (dec_false Shared00.fact397) (dec_true Shared00.fact434) (dec_true Shared00.fact458) (dec_false Shared00.fact442) (dec_true Shared00.fact430) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact248) (dec_true Shared00.fact418) (dec_true Shared00.fact423) (dec_true Shared00.fact415) (dec_true Shared00.fact468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨Shared00.fact411, Shared00.fact455⟩, realises171⟩
-- 0000011110011001110100000111111: sum(cantor-set, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) := ⟨fact275, fact280, fact281, fact288, fact289, fact290, fact273, fact291, fact292, fact293, fact274, fact294, fact295, fact296, fact297, fact282, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact277, fact307, fact308, fact309, fact310, fact311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (ℕ))) = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  Core.mk_realises 2114689504 (dec_false fact275) (dec_false fact280) (dec_false fact281) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_true fact273) (dec_true fact291) (dec_true fact292) (dec_false fact293) (dec_false fact274) (dec_true fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_true fact282) (dec_true fact298) (dec_true fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact277) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_true fact310) (dec_true fact311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (ℕ))), inferInstance, ⟨fact312, fact313⟩, realises174⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact314, fact315, Shared03.fact111, fact316, fact317, Shared03.fact121, Shared03.fact110, fact168, fact167, Shared03.fact104, Shared03.fact98, Shared03.fact113, Shared03.fact102, fact318, fact319, Shared03.fact77, Shared03.fact107, Shared03.fact117, Shared03.fact105, Shared03.fact106, fact320, fact321, fact322, fact323, Shared03.fact114, fact276, Shared03.fact85, Shared03.fact95, Shared03.fact100, Shared03.fact93, Shared03.fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact314) (dec_false fact315) (dec_false Shared03.fact111) (dec_false fact316) (dec_false fact317) (dec_true Shared03.fact121) (dec_true Shared03.fact110) (dec_true fact168) (dec_true fact167) (dec_true Shared03.fact104) (dec_false Shared03.fact98) (dec_true Shared03.fact113) (dec_true Shared03.fact102) (dec_false fact318) (dec_false fact319) (dec_true Shared03.fact77) (dec_true Shared03.fact107) (dec_true Shared03.fact117) (dec_false Shared03.fact105) (dec_true Shared03.fact106) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false Shared03.fact114) (dec_true fact276) (dec_true Shared03.fact85) (dec_true Shared03.fact95) (dec_true Shared03.fact100) (dec_true Shared03.fact93) (dec_true Shared03.fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨Shared03.fact89, Shared03.fact116⟩, realises175⟩
-- 0000011110011000110100100111111: sum(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) := ⟨Shared02.fact357, Shared02.fact358, Shared02.fact366, fact324, fact325, fact326, Shared02.fact374, fact327, fact328, fact329, Shared02.fact362, fact330, fact331, Shared02.fact359, Shared02.fact363, Shared02.fact355, Shared02.fact365, Shared02.fact372, Shared02.fact369, Shared02.fact364, fact332, fact333, Shared02.fact361, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ)) = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  Core.mk_realises 2118851040 (dec_false Shared02.fact357) (dec_false Shared02.fact358) (dec_false Shared02.fact366) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_true Shared02.fact374) (dec_true fact327) (dec_true fact328) (dec_false fact329) (dec_false Shared02.fact362) (dec_true fact330) (dec_true fact331) (dec_false Shared02.fact359) (dec_false Shared02.fact363) (dec_false Shared02.fact355) (dec_true Shared02.fact365) (dec_true Shared02.fact372) (dec_false Shared02.fact369) (dec_true Shared02.fact364) (dec_false fact332) (dec_false fact333) (dec_true Shared02.fact361) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_true fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ)), inferInstance, ⟨Shared02.fact356, Shared02.fact371⟩, realises180⟩
-- 0000011110011000110011110111111: product(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (¬(PreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) := ⟨fact342, fact343, Shared01.fact247, fact344, fact345, Shared01.fact273, Shared01.fact270, fact346, Shared01.fact233, Shared01.fact260, Shared01.fact235, fact347, fact348, fact349, fact350, Shared01.fact198, Shared01.fact244, Shared01.fact266, Shared01.fact256, Shared01.fact237, fact351, fact352, Shared01.fact226, fact353, Shared01.fact258, fact355, fact356, Shared01.fact234, Shared01.fact236, Shared01.fact230, Shared01.fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((ℕ → Bool) × (ℕ)) = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  Core.mk_realises 2129861088 (dec_false fact342) (dec_false fact343) (dec_false Shared01.fact247) (dec_false fact344) (dec_false fact345) (dec_true Shared01.fact273) (dec_true Shared01.fact270) (dec_true fact346) (dec_true Shared01.fact233) (dec_false Shared01.fact260) (dec_false Shared01.fact235) (dec_true fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false Shared01.fact198) (dec_true Shared01.fact244) (dec_true Shared01.fact266) (dec_false Shared01.fact256) (dec_false Shared01.fact237) (dec_true fact351) (dec_true fact352) (dec_true Shared01.fact226) (dec_true fact353) (dec_false Shared01.fact258) (dec_true fact355) (dec_true fact356) (dec_true Shared01.fact234) (dec_true Shared01.fact236) (dec_true Shared01.fact230) (dec_true Shared01.fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (ℕ)), inferInstance, ⟨Shared01.fact202, Shared01.fact264⟩, realises183⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared02.fact10, Shared02.fact11, Shared02.fact25, fact357, fact358, Shared02.fact41, Shared02.fact32, Shared02.fact31, Shared02.fact29, Shared03.fact103, Shared03.fact78, Shared02.fact33, Shared03.fact101, Shared02.fact12, Shared02.fact19, Shared03.fact97, Shared02.fact26, Shared02.fact38, Shared02.fact28, Shared02.fact22, Shared02.fact23, Shared02.fact4, Shared02.fact14, Shared02.fact3, Shared02.fact35, Shared03.fact123, Shared03.fact91, Shared03.fact94, Shared03.fact99, Shared03.fact92, Shared03.fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared02.fact10) (dec_false Shared02.fact11) (dec_true Shared02.fact25) (dec_false fact357) (dec_false fact358) (dec_true Shared02.fact41) (dec_true Shared02.fact32) (dec_true Shared02.fact31) (dec_true Shared02.fact29) (dec_true Shared03.fact103) (dec_true Shared03.fact78) (dec_true Shared02.fact33) (dec_true Shared03.fact101) (dec_false Shared02.fact12) (dec_false Shared02.fact19) (dec_false Shared03.fact97) (dec_true Shared02.fact26) (dec_true Shared02.fact38) (dec_false Shared02.fact28) (dec_true Shared02.fact22) (dec_true Shared02.fact23) (dec_true Shared02.fact4) (dec_true Shared02.fact14) (dec_true Shared02.fact3) (dec_false Shared02.fact35) (dec_true Shared03.fact123) (dec_true Shared03.fact91) (dec_true Shared03.fact94) (dec_true Shared03.fact99) (dec_true Shared03.fact92) (dec_true Shared03.fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared02.fact6, Shared03.fact115⟩, realises187⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
