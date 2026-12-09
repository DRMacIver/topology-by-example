/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
import TopologyByExample.Theorems.PolishSpacesExamples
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
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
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
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact2 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h21 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h23 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h23
  have h24 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h24
  have _h22 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic61 _ _ _ Shared03.fact25 («conditional_rule.product-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact3 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic50 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact39 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic29 _ _ _ fact5 Shared00.fact180 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact7 : BaireSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact8 : T1Space (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact75 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact9 : T1Space ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic29 _ _ _ fact8 Shared00.fact195 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact10 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic77 _ _ _ _ Shared02.fact38 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact11 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic78 _ _ fact10 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact12 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic61 _ _ _ fact11 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact13 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h48 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h50 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h50
  have h51 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h51
  have _h49 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic161 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact30 fact7 fact9 fact12 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact14 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic50 _ _ _ fact13 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact15 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact14 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact16 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact76 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
private theorem fact17 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic29 _ _ _ fact16 Shared00.fact196 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact18 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact31 fact17 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact19 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact107 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact20 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic65 _ _ _ fact19 Shared02.fact141 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic74 _ _ _ fact18 fact20 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact22 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h69 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h71 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h71
  have h72 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h72
  have _h70 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic61 _ _ _ Shared03.fact30 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact23 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic50 _ _ _ fact22 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact24 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h77 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h79 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h79
  have h80 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h80
  have _h78 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic61 _ _ _ Shared03.fact32 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact25 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic50 _ _ _ fact24 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h85 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h87 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h87
  have h88 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h88
  have _h86 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic61 _ _ _ Shared03.fact33 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact27 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h93 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h95 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h95
  have h96 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h96
  have _h94 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic61 _ _ _ Shared03.fact14 («conditional_rule.product-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic50 _ _ _ fact28 («conditional_rule.sum-scattered» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact30 : ¬(DiscreteTopology (sp3)) :=
  have h102 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h102
  have h103 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h103
  have _h101 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic52 _ _ Shared03.fact15 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact31 : ¬(DiscreteTopology (sp0)) :=
  propLogic50 _ _ _ fact30 («conditional_rule.sum-discrete» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact32 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic62 _ _ _ Shared02.fact138 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact33 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic56 _ _ _ fact32 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact34 : ¬(ContractibleSpace (sp0)) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact35 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact36 : ¬(CompactSpace (sp3)) :=
  have _h116 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h118 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h118
  have h119 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h119
  have _h117 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic61 _ _ _ Shared03.fact3 («conditional_rule.product-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact37 : ¬(CompactSpace (sp0)) :=
  propLogic50 _ _ _ fact36 («conditional_rule.sum-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact38 : ¬(LocallyCompactSpace (sp3)) :=
  have _h124 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h126 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h126
  have h127 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h127
  have _h125 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic70 _ _ _ Shared03.fact24 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact39 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic50 _ _ _ fact38 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact40 : ¬(SigmaCompactSpace (sp3)) :=
  have _h132 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h134 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h134
  have h135 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h135
  have _h133 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic61 _ _ _ Shared03.fact2 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact41 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic50 _ _ _ fact40 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact42 : T2Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact105 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact43 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact70 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact44 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact45 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact46 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact47 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic95 _ _ _ _ _ fact42 fact44 fact45 fact46 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact48 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic61 _ _ _ fact47 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact49 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic56 _ _ _ fact48 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact50 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic61 _ _ _ Shared03.fact20 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact51 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact92 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact52 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact53 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact54 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic67 _ _ _ fact53 Shared02.fact132 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact55 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic57 _ _ _ fact50 fact54 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact56 : RegularSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact99 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact57 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact58 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact59 : LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic65 _ _ _ fact58 Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h174 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h174
  have h176 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h176
  have h177 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h177
  have h175 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h175
  have _h173 : Nonempty (sp3) := inferInstance
  have h179 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h179
  have _h178 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  propLogic162 _ _ _ _ _ fact38 fact59 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact61 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact60 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact62 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact47 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact63 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic29 _ _ _ fact62 Shared00.fact184 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact64 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact29 fact63 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact65 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact102 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact66 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic65 _ _ _ fact65 Shared02.fact120 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact67 : TopologyByExample.NowhereLocallyCompactSpace (sp3) :=
  propLogic144 _ _ _ Shared03.fact27 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact68 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact69 : TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic29 _ _ _ fact68 Shared00.fact192 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact70 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h201 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h203 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h203
  have h204 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h204
  have _h202 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic163 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact13 Shared03.fact21 fact69 fact63 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact71 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic164 _ _ _ _ _ _ _ _ _ _ fact64 fact66 fact67 fact59 fact70 («conditional_rule.sum-nlc-lc-symmetry» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact61 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact73 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h211 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h213 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h213
  have h214 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h214
  have _h212 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic70 _ _ _ Shared03.fact28 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact74 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic53 _ _ _ fact73 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact75 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact72 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact76 : SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic29 _ _ _ fact75 Shared00.fact185 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact77 : SecondCountableTopology (sp3) :=
  propLogic29 _ _ _ Shared03.fact13 fact76 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact78 : SecondCountableTopology (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact101 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact79 : SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic65 _ _ _ fact78 Shared02.fact119 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact80 : SecondCountableTopology (sp0) :=
  propLogic74 _ _ _ fact77 fact79 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact81 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h232 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h234 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h234
  have h235 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h235
  have _h233 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic70 _ _ _ Shared03.fact16 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact82 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic50 _ _ _ fact81 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h238 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h217 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact80 fact82 h238
  exact h217
private theorem fact84 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h242 : Nonempty (ℕ → ℕ) := inferInstance
  have _h243 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic107 _ _ _ Shared00.fact190 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact85 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h245 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h247 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h247
  have h248 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h248
  have _h246 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic107 _ _ _ fact84 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact86 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic50 _ _ _ fact85 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact87 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h254 : Nonempty (ℕ → ℕ) := inferInstance
  have _h255 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic107 _ _ _ Shared00.fact189 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact88 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h257 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h259 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h259
  have h260 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h260
  have _h258 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic107 _ _ _ fact87 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact89 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ fact88 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact90 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h266 : Nonempty (ℕ → ℕ) := inferInstance
  have _h267 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic107 _ _ _ Shared00.fact187 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact91 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h269 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h271 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h271
  have h272 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h272
  have _h270 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic107 _ _ _ fact90 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact92 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ fact91 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact93 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h278 : Nonempty (ℕ → ℕ) := inferInstance
  have _h279 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic107 _ _ _ Shared00.fact186 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h281 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h283 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h283
  have h284 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h284
  have _h282 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic107 _ _ _ fact93 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact95 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ fact94 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact96 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact4 fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact97 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic65 _ _ _ fact43 Shared02.fact115 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact98 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic74 _ _ _ fact96 fact97 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact99 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic74 _ _ _ fact64 fact66 («conditional_rule.sum-separable» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact100 : ¬(PreconnectedSpace (sp2)) :=
  have _h296 : Nonempty (ℕ → Bool) := inferInstance
  have h298 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h298
  have h300 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h300
  have h301 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h301
  have h299 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h299
  have _h297 : Nonempty (sp3) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact101 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h304 : Nonempty (ℕ → Bool) := inferInstance
  have h306 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h306
  have h308 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h308
  have h309 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h309
  have h307 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h307
  have _h305 : Nonempty (sp3) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact102 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ _ Shared03.fact78 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact103 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic121 _ _ _ fact102 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact104 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact100 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact105 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic123 _ _ _ fact13 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact106 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact105 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact107 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic120 _ _ _ fact19 fact18 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact108 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic123 _ _ _ fact22 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact109 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic123 _ _ _ fact24 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact110 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic123 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact111 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact112 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic121 _ _ _ fact111 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact113 : ¬(DiscreteTopology (sp2)) :=
  propLogic121 _ _ _ fact52 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact114 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact98 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact115 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared02.fact69 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
private theorem fact116 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic29 _ _ _ fact115 Shared00.fact193 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact117 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact26 fact116 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact118 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic120 _ _ _ fact114 fact117 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact119 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact120 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact100 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact121 : ¬(CompactSpace (sp2)) :=
  propLogic123 _ _ _ fact36 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact122 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic123 _ _ _ fact38 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact123 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic123 _ _ _ fact40 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact124 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic121 _ _ _ fact47 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact125 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic165 _ _ _ fact53 fact50 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact126 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact97 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h362 : Nonempty (ℕ → Bool) := inferInstance
  have h364 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h364
  have h366 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h366
  have h367 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h367
  have h365 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h365
  have _h363 : Nonempty (sp3) := inferInstance
  propLogic142 _ _ _ _ _ fact126 fact22 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact128 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic166 _ _ _ _ _ _ _ _ _ _ fact65 fact64 fact58 fact67 fact70 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact130 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact131 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact110 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact132 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact131 fact43 fact78 fact52 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact133 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic153 _ _ _ fact132 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact134 : SecondCountableTopology (sp2) :=
  propLogic120 _ _ _ fact78 fact77 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact135 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic123 _ _ _ fact81 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h386 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h381 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact134 fact135 h386
  exact h381
private theorem fact137 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic123 _ _ _ fact85 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact138 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic123 _ _ _ fact88 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact139 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic123 _ _ _ fact91 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact140 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic123 _ _ _ fact94 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact141 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic120 _ _ _ fact43 fact96 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact142 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic120 _ _ _ fact65 fact64 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact143 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic75 _ _ Shared02.fact44 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact144 : ¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h403 : Nonempty (ℕ → ℕ) := inferInstance
  have _h404 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic61 _ _ _ fact143 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact145 : ¬(PreconnectedSpace (sp3)) :=
  have _h406 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h408 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h408
  have h409 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h409
  have _h407 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic62 _ _ _ fact144 («conditional_rule.product-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact146 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h412 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h414 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h414
  have h415 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h415
  have _h413 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic61 _ _ _ Shared03.fact11 («conditional_rule.product-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact147 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic66 _ _ Shared02.fact43 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact148 : ¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h422 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic52 _ _ fact147 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact149 : ¬(Subsingleton ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic8 _ _ fact148 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact150 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact19 fact149 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact151 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic8 _ _ fact150 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact152 : ¬(ContractibleSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact12 («conditional_rule.product-contractible» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact153 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic87 _ _ _ _ Shared02.fact54 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact154 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic70 _ _ _ fact153 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact155 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic107 _ _ _ fact154 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact156 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h437 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h439 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h439
  have h440 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h440
  have _h438 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  propLogic167 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact21 fact69 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact157 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact156 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact158 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h447 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h446 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact77 fact81 h447
  exact h446
private theorem fact160 : ¬(PreconnectedSpace (sp1)) :=
  have h451 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h451
  have h450 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h451
    exact (inferInstance))
  let : Nonempty ℕ := h450
  have _h449 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have h453 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h453
  have h455 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h455
  have h456 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h456
  have h454 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h454
  have _h452 : Nonempty (sp3) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact161 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h461 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h461
  have h460 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h461
    exact (inferInstance))
  let : Nonempty ℕ := h460
  have _h459 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have h463 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h463
  have h465 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h465
  have h466 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h466
  have h464 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h464
  have _h462 : Nonempty (sp3) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact162 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic56 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact163 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic7 _ _ fact160 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact164 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic56 _ _ _ fact13 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact165 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact164 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact166 : Countable (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact40 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact167 : T1Space (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact75 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact168 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
private theorem fact169 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact168 Shared02.fact76 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact170 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic74 _ _ _ fact169 fact18 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact171 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic56 _ _ _ fact22 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact172 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic56 _ _ _ fact24 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact173 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact174 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic56 _ _ _ fact28 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact175 : ¬(DiscreteTopology (sp1)) :=
  propLogic56 _ _ _ fact30 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact176 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact56 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact177 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact176 fact167 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact178 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
private theorem fact179 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact178 Shared02.fact69 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact180 : TopologyByExample.PunctiformSpace (sp1) :=
  propLogic74 _ _ _ fact179 fact117 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact181 : ¬(ContractibleSpace (sp1)) :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact182 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic8 _ _ fact160 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact183 : ¬(CompactSpace (sp1)) :=
  propLogic56 _ _ _ fact36 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact184 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic56 _ _ _ fact38 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact185 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic56 _ _ _ fact40 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact186 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared02.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact187 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic50 _ _ _ fact186 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact188 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact189 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic129 _ _ _ fact188 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact190 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact177 Shared02.fact68 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact191 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h529 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h529
  have h528 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h529
    exact (inferInstance))
  let : Nonempty ℕ := h528
  have _h527 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have h531 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h531
  have h533 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h533
  have h534 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  let : Nonempty TopologyByExample.RSWSpace := h534
  have h532 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h532
  have _h530 : Nonempty (sp3) := inferInstance
  propLogic168 _ _ _ _ _ fact190 fact22 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact192 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact191 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h543 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h542 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic151 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared02.fact40 Shared02.fact33 h543
    exact h542
private theorem fact194 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic126 _ _ Shared02.fact48 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h546 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h541 : FirstCountableTopology (OnePoint (ℕ)) := propLogic36 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact193 fact194 h546
    exact h541
private theorem fact196 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact166 fact195 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact197 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact196 Shared02.fact72 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact198 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact176 Shared02.fact56 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact199 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic103 _ _ Shared02.fact38 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact200 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic50 _ _ _ fact199 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact201 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic169 _ _ _ _ _ _ _ fact197 fact77 fact198 fact200 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact202 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact203 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic55 _ _ _ fact73 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact204 : SecondCountableTopology (sp1) :=
  propLogic74 _ _ _ fact197 fact77 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact205 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic56 _ _ _ fact81 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h565 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h560 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact204 fact205 h565
  exact h560
private theorem fact207 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic56 _ _ _ fact85 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact208 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ fact88 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact209 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ fact91 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact210 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ fact94 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact211 : CompactSpace (OnePoint (ℕ)) :=
  propLogic157 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact212 : T2Space (OnePoint (ℕ)) :=
  propLogic158 _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact213 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic159 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact59 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact214 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic160 _ _ _ _ _ fact211 fact212 fact213 fact176 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact215 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ _ fact214 fact194 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact216 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact217 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact218 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact217 Shared02.fact39 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact219 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic74 _ _ _ fact218 fact96 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact220 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact47 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact221 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact220 Shared02.fact47 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact222 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic74 _ _ _ fact221 fact64 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact223 : ¬(PreconnectedSpace (sp4)) :=
  have _h599 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  have h602 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h602
  have h601 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h602
    exact (inferInstance))
  let : Nonempty ℕ := h601
  have _h600 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact224 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h605 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  have h608 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h608
  have h607 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h608
    exact (inferInstance))
  let : Nonempty ℕ := h607
  have _h606 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact225 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact226 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact227 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
private theorem fact228 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact229 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic30 _ _ _ fact226 fact228 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
private theorem fact230 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic121 _ _ _ fact229 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact231 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic8 _ _ fact231 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact233 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact234 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic120 _ _ _ fact233 fact169 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact235 : TotallyDisconnectedSpace (sp4) :=
  propLogic120 _ _ _ fact226 fact190 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact236 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic170 _ _ _ Shared02.fact65 Shared02.fact78 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact237 : T0Space (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact66 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact238 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic36 _ _ _ fact236 fact237 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
private theorem fact239 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact238 Shared02.fact67 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact240 : TotallySeparatedSpace (sp4) :=
  propLogic120 _ _ _ fact225 fact239 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact241 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic121 _ _ _ fact227 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact242 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact243 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact244 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ _ fact243 fact227 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact245 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic121 _ _ _ fact244 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact246 : ¬(DiscreteTopology (sp4)) :=
  propLogic121 _ _ _ fact228 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact247 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.CompleteErdos)))
private theorem fact248 : TopologyByExample.PunctiformSpace (sp4) :=
  propLogic120 _ _ _ fact247 fact179 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact249 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)))
private theorem fact250 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic150 _ _ _ _ _ _ _ _ Shared02.fact55 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact251 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact250 Shared02.fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact252 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic120 _ _ _ fact249 fact251 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact253 : ¬(ContractibleSpace (sp4)) :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact254 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic8 _ _ fact223 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact255 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
private theorem fact256 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact255 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact257 : ¬(CompactSpace (sp4)) :=
  propLogic121 _ _ _ fact256 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact258 : T2Space TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
private theorem fact259 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic171 _ _ _ _ fact258 fact226 fact227 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact260 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact261 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic121 _ _ _ fact260 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact262 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic121 _ _ _ fact255 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact263 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic123 _ _ _ fact186 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact264 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic124 _ _ _ fact188 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact265 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic172 _ _ _ _ _ _ _ _ _ _ _ _ _ fact228 fact188 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact266 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact265 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact267 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact268 : SecondCountableTopology TopologyByExample.CompleteErdos :=
  propLogic4 _ _ _ fact243 fact267 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact269 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic152 _ _ _ _ _ _ _ fact268 fact197 fact198 fact200 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact270 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact271 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_rigid
private theorem fact272 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic153 _ _ _ fact271 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact273 : SecondCountableTopology (sp4) :=
  propLogic120 _ _ _ fact268 fact197 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact274 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_embeddableInRealLine
private theorem fact275 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic121 _ _ _ fact274 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h699 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h694 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact273 fact275 h699
  exact h694
private theorem fact277 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_dimAtMostOne
private theorem fact278 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic154 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact52 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
private theorem fact279 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact278 Shared02.fact52 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact280 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic120 _ _ _ fact277 fact279 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact281 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact282 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic154 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact53 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
private theorem fact283 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact282 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact284 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic120 _ _ _ fact281 fact283 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact285 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
private theorem fact286 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic5 _ _ _ _ fact281 fact268 fact285 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact287 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic155 _ _ Shared02.fact51 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
private theorem fact288 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact287 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact289 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic120 _ _ _ fact286 fact288 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact290 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
private theorem fact291 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact290 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
private theorem fact292 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic13 _ _ _ _ fact268 fact291 fact286 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact293 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic156 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact77 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
private theorem fact294 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact293 Shared02.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact295 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic120 _ _ _ fact292 fact294 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact296 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic120 _ _ _ fact242 fact218 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact297 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic120 _ _ _ fact267 fact221 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact298 : ¬(PreconnectedSpace (sp5)) :=
  have _h741 : Nonempty (ℕ → Bool) := inferInstance
  have h744 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h744
  have h743 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h744
    exact (inferInstance))
  let : Nonempty ℕ := h743
  have _h742 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact299 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h747 : Nonempty (ℕ → Bool) := inferInstance
  have h750 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h750
  have h749 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h750
    exact (inferInstance))
  let : Nonempty ℕ := h749
  have _h748 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact300 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic121 _ _ _ fact102 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact301 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact298 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact302 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ fact301 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact303 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic120 _ _ _ fact19 fact169 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact304 : TotallyDisconnectedSpace (sp5) :=
  propLogic120 _ _ _ fact126 fact190 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact305 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact108 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact306 : TotallySeparatedSpace (sp5) :=
  propLogic120 _ _ _ fact305 fact239 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact307 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact236 Shared02.fact65 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact308 : ZeroDimensionalSpace (sp5) :=
  propLogic120 _ _ _ fact131 fact307 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact309 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic121 _ _ _ fact111 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact310 : ¬(DiscreteTopology (sp5)) :=
  propLogic121 _ _ _ fact52 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact311 : TopologyByExample.PunctiformSpace (sp5) :=
  propLogic120 _ _ _ fact114 fact179 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact312 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact313 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact314 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic120 _ _ _ fact313 fact251 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact315 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact299 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact316 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact298 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact317 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact318 : ¬(CompactSpace (sp5)) :=
  propLogic123 _ _ _ fact317 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact319 : RegularSpace (OnePoint (ℕ)) :=
  propLogic173 _ _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact320 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact319 fact216 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact321 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact320 Shared02.fact63 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact322 : LocallyCompactSpace (sp5) :=
  propLogic120 _ _ _ fact58 fact321 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact323 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
private theorem fact324 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact323 Shared02.fact73 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact325 : SigmaCompactSpace (sp5) :=
  propLogic120 _ _ _ fact45 fact324 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact326 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic121 _ _ _ fact47 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact327 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic124 _ _ _ fact188 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact328 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic172 _ _ _ _ _ _ _ _ _ _ _ _ _ fact52 fact188 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact329 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact328 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact330 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic152 _ _ _ _ _ _ _ fact78 fact197 fact198 fact200 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact331 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact332 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic153 _ _ _ fact132 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact333 : SecondCountableTopology (sp5) :=
  propLogic120 _ _ _ fact78 fact197 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact334 : T1Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact106 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact335 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact167 Shared02.fact75 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact336 : T1Space (sp5) :=
  propLogic120 _ _ _ fact334 fact335 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h825 : (ZeroDimensionalSpace (sp5)) → (SecondCountableTopology (sp5)) → (T1Space (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp5
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp5) := h1
      let : SecondCountableTopology (sp5) := h2
      let : T1Space (sp5) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)
    have h816 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic94 (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) (T1Space (sp5)) (ZeroDimensionalSpace (sp5)) fact308 fact333 fact336 h825
    exact h816
private theorem fact338 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic174 _ _ _ _ _ _ _ _ Shared02.fact33 Shared02.fact40 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact339 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact338 Shared02.fact50 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact340 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic120 _ _ _ fact312 fact339 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact341 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact342 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic120 _ _ _ fact341 fact279 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact343 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact344 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic120 _ _ _ fact343 fact283 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact345 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact346 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic120 _ _ _ fact345 fact288 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact347 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h847 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h846 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact347 h847
    exact h846
private theorem fact349 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ _ _ fact78 fact348 fact345 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact350 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic120 _ _ _ fact349 fact294 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact351 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic120 _ _ _ fact43 fact218 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact352 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic120 _ _ _ fact65 fact221 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact353 : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic41 _ _ _ fact190 fact200 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact354 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic8 _ _ Shared02.fact44 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact355 : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic55 _ _ _ fact354 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact356 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic17 _ _ _ fact198 fact355 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact357 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic30 _ _ _ fact177 fact199 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact358 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic50 _ _ _ fact357 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact359 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic17 _ _ _ fact198 fact355 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact360 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact361 : ParacompactSpace ℕ :=
  propLogic0 _ _ Shared02.fact58 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
private theorem fact362 : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact360 fact361 («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact363 : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic175 _ _ _ _ fact362 fact198 fact317 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact364 : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic7 _ _ fact356 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact365 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic12 _ _ _ fact339 fact317 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact366 : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic176 _ _ _ _ _ _ _ _ _ _ _ _ _ fact199 Shared02.fact57 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact367 : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic7 _ _ fact366 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact368 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic169 _ _ _ _ _ _ _ fact196 Shared02.fact72 fact176 fact199 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact369 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic7 _ _ fact367 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact370 : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h891 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h890 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic94 (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) fact307 fact197 fact335 h891
    exact h890
private theorem fact372 : TotallyDisconnectedSpace (sp6) :=
  propLogic65 _ _ _ fact126 fact177 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact373 : ¬(DiscreteTopology (sp6)) :=
  propLogic61 _ _ _ fact52 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact374 : ¬(PreconnectedSpace (sp6)) :=
  propLogic41 _ _ _ fact372 fact373 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
private theorem fact375 : CompactSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact73 («conditional_rule.countable-power-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h902 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint (ℕ)
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h899 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic177 (CompactSpace (OnePoint (ℕ))) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact375 fact211 fact347 fact193 h902
    exact h899
private theorem fact377 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic178 _ _ _ Shared03.fact79 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
private theorem fact378 : ¬(LocallyPathConnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact377 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) := by
  have h907 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp6)) → (LocallyPathConnectedSpace (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp6) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp6))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp6))
  have h898 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) := propLogic25 (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (LocallyPathConnectedSpace (sp6)) (TopologyByExample.PathPreconnectedSpace (sp6)) fact376 fact378 h907
  exact h898
private theorem fact380 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact102 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact381 : CompactSpace (sp6) :=
  propLogic65 _ _ _ fact375 fact211 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact382 : NormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
private theorem fact383 : NormalSpace (OnePoint (ℕ)) :=
  propLogic173 _ _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem fact384 : NormalSpace (sp6) :=
  propLogic65 _ _ _ fact382 fact383 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact385 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic8 _ _ Shared03.fact78 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
private theorem fact386 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic75 _ _ fact385 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
private theorem fact387 : ¬(TopologyByExample.StronglyConnectedSpace (sp6)) :=
  propLogic70 _ _ _ fact386 («conditional_rule.sum-strongly-connected-summands» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact388 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic179 _ _ _ _ fact381 fact384 fact387 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp6)))
private theorem fact389 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic8 _ _ fact388 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact390 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic65 _ _ _ fact19 fact168 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact391 : TotallySeparatedSpace (sp6) :=
  propLogic65 _ _ _ fact305 fact238 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact392 : ZeroDimensionalSpace (sp6) :=
  propLogic65 _ _ _ fact131 fact236 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact393 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic61 _ _ _ fact111 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact394 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic65 _ _ _ fact114 fact178 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact395 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic65 _ _ _ fact313 fact250 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact396 : ¬(ContractibleSpace (sp6)) :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact397 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic8 _ _ fact374 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact398 : LocallyCompactSpace (sp6) :=
  propLogic65 _ _ _ fact58 fact320 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact399 : SigmaCompactSpace (sp6) :=
  propLogic65 _ _ _ fact45 fact323 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact400 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic61 _ _ _ fact47 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact401 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic180 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact402 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic181 _ _ _ fact176 fact401 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact403 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic98 _ _ _ fact402 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact404 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ _ _ fact52 fact402 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact405 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact404 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact406 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic152 _ _ _ _ _ _ _ fact78 fact196 fact176 fact199 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact407 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic7 _ _ fact405 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact408 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic70 _ _ _ fact132 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact409 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic65 _ _ _ fact312 fact338 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact410 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic65 _ _ _ fact341 fact278 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact411 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic65 _ _ _ fact343 fact282 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact412 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic65 _ _ _ fact345 fact287 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact413 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic65 _ _ _ fact349 fact293 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact414 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic65 _ _ _ fact43 fact217 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact415 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic65 _ _ _ fact65 fact220 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact416 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic41 _ _ _ fact177 fact199 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact417 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic8 _ _ fact199 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact418 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogic182 _ _ _ fact168 fact417 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact419 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic183 _ _ _ _ fact211 fact212 fact417 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact420 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic8 _ _ fact419 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact421 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic7 _ _ fact418 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact422 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic8 _ _ fact416 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact423 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic30 _ _ _ fact176 fact199 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact424 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic7 _ _ fact423 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem fact425 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic184 _ _ _ fact166 fact199 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact426 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic7 _ _ fact424 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (OnePoint (ℕ))))
private theorem fact427 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic175 _ _ _ _ fact176 fact167 fact199 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact428 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h1005 : Nonempty (ℕ → Bool) := inferInstance
  have h1007 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1007
  have _h1006 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1007
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact429 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h1010 : Nonempty (ℕ → Bool) := inferInstance
  have h1012 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1012
  have _h1011 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1012
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact430 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic61 _ _ _ fact102 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact431 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact428 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact432 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic8 _ _ fact431 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact433 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact19 Shared02.fact76 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact434 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact126 Shared02.fact68 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact435 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact305 Shared02.fact67 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact436 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact131 Shared02.fact65 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact437 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic61 _ _ _ fact111 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact438 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic61 _ _ _ fact52 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact439 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact114 Shared02.fact69 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact440 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact313 Shared02.fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact441 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact429 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact442 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic8 _ _ fact428 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact443 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic62 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact444 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact58 Shared02.fact63 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact445 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact45 Shared02.fact73 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact446 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic61 _ _ _ fact47 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact447 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact448 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h1051 : Nonempty (ℕ → Bool) := inferInstance
  have h1053 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1053
  have _h1052 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1053
    exact (inferInstance))
  propLogic99 _ _ _ fact102 Shared02.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact449 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact448 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact450 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h1059 : Nonempty (ℕ → Bool) := inferInstance
  propLogic97 _ _ _ _ _ _ fact375 fact131 fact78 fact334 fact53 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact451 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic29 _ _ _ fact450 Shared02.fact49 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact452 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact449 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact453 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic70 _ _ _ fact132 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact454 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact78 Shared02.fact72 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact455 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact334 Shared02.fact75 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1071 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h1066 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic94 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact436 fact454 fact455 h1071
    exact h1066
private theorem fact457 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact312 Shared02.fact50 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact458 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact341 Shared02.fact52 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact459 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact343 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact460 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact345 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact461 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact349 Shared02.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact462 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact43 Shared02.fact39 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact463 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact65 Shared02.fact47 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact464 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic75 _ _ Shared03.fact78 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact465 : ¬(PreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1089 : Nonempty (ℕ → Bool) := inferInstance
  have h1091 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1091
  have _h1090 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1091
    exact (inferInstance))
  propLogic61 _ _ _ fact464 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact466 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic75 _ _ Shared03.fact79 («conditional_rule.countable-power-path-connected» (X := (Bool)))
private theorem fact467 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1096 : Nonempty (ℕ → Bool) := inferInstance
  have h1098 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1098
  have _h1097 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1098
    exact (inferInstance))
  propLogic61 _ _ _ fact466 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact468 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1101 : Nonempty (ℕ → Bool) := inferInstance
  have h1103 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1103
  have _h1102 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1103
    exact (inferInstance))
  propLogic61 _ _ _ fact102 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact469 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
private theorem fact470 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic7 _ _ fact469 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact471 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic101 _ _ _ fact470 Shared02.fact43 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact472 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic8 _ _ fact471 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact473 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact19 Shared02.fact76 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact474 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact126 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact475 : TotallySeparatedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact305 Shared02.fact67 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact476 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact131 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact477 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1120 : Nonempty (ℕ → Bool) := inferInstance
  have h1122 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1122
  have _h1121 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1122
    exact (inferInstance))
  propLogic61 _ _ _ fact111 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact478 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have h1126 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1126
  have _h1125 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1126
    exact (inferInstance))
  propLogic52 _ _ fact52 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact479 : TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact114 Shared02.fact69 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact480 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h1131 : Nonempty (ℕ → Bool) := inferInstance
  have h1133 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1133
  have _h1132 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1133
    exact (inferInstance))
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ _ _ fact313 Shared02.fact40 Shared02.fact68 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact481 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact466 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
private theorem fact482 : ¬(ContractibleSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic61 _ _ _ fact481 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact483 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic87 _ _ _ _ Shared03.fact87 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
private theorem fact484 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ))) :=
  propLogic70 _ _ _ fact483 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact485 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1144 : Nonempty (ℕ → Bool) := inferInstance
  have h1146 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1146
  have _h1145 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1146
    exact (inferInstance))
  propLogic62 _ _ _ Shared02.fact38 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact486 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact58 Shared02.fact63 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact487 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact45 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact488 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic67 _ _ _ fact47 Shared02.fact64 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact489 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic61 _ _ _ fact53 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact490 : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact51 Shared02.fact60 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact491 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact492 : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact491 Shared02.fact37 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact493 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic117 _ _ _ _ _ fact450 Shared02.fact33 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact494 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact46 Shared02.fact36 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact495 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1167 : Nonempty (ℕ → Bool) := inferInstance
  have h1169 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1169
  have _h1168 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1169
    exact (inferInstance))
  propLogic70 _ _ _ fact132 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact496 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact78 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact497 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact334 Shared02.fact75 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1176 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h1171 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic94 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) fact476 fact496 fact497 h1176
    exact h1171
private theorem fact499 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic94 _ _ _ _ fact476 fact496 fact497 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact500 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic71 _ _ _ _ _ fact375 Shared02.fact61 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact501 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact500 fact476 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact502 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact501 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact503 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact345 Shared02.fact51 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact504 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have h1190 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1190
  have _h1189 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1190
    exact (inferInstance))
  propLogic72 _ _ _ Shared02.fact33 fact348 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact505 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic13 _ _ _ _ fact496 fact504 fact503 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact506 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact43 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact507 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact65 Shared02.fact47 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact508 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogic7 _ _ Shared02.fact44 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ)))
private theorem fact509 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic175 _ _ _ _ fact361 Shared02.fact56 Shared02.fact38 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
-- 0000010000000000000000000000000: sum(product(complete-erdos-dispersion-space, product(baire-space, rsw-space)), sum(cantor-set, pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(PreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact0, fact1, fact3, fact4, fact15, fact21, fact23, fact25, fact27, fact29, fact31, fact33, fact14, fact34, fact35, fact37, fact39, fact41, fact49, fact55, fact60, fact61, fact71, fact72, fact74, fact83, fact82, fact86, fact89, fact92, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (32 : Nat).testBit i.val) :=
  Core.mk_realises 32 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact15) (dec_true fact21) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_false fact33) (dec_false fact14) (dec_false fact34) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_false fact49) (dec_false fact55) (dec_false fact60) (dec_false fact61) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact83) (dec_false fact82) (dec_false fact86) (dec_false fact89) (dec_false fact92) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact98, fact99⟩, realises5⟩
-- 0000010000010000000000000000000: sum(cantor-set, product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact100, fact101, fact103, fact104, fact106, fact107, fact108, fact109, fact110, fact112, fact113, fact118, fact105, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact127, fact128, fact129, fact130, fact133, fact136, fact135, fact137, fact138, fact139, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (2080 : Nat).testBit i.val) :=
  Core.mk_realises 2080 (dec_false fact100) (dec_false fact101) (dec_false fact103) (dec_false fact104) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_true fact118) (dec_false fact105) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact133) (dec_false fact136) (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact141, fact142⟩, realises6⟩
-- 0000010000010000001000000000000: product(complete-erdos-dispersion-space, product(baire-space, rsw-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) := ⟨fact145, fact146, fact2, fact150, fact151, fact18, fact22, fact24, fact26, fact28, fact30, fact117, fact13, fact152, fact155, fact36, fact38, fact40, fact67, fact50, fact156, fact157, fact70, fact158, fact73, fact159, fact81, fact85, fact88, fact91, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) = (fun i ↦ (264224 : Nat).testBit i.val) :=
  Core.mk_realises 264224 (dec_false fact145) (dec_false fact146) (dec_false fact2) (dec_false fact150) (dec_false fact151) (dec_true fact18) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_true fact117) (dec_false fact13) (dec_false fact152) (dec_false fact155) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_true fact67) (dec_false fact50) (dec_false fact156) (dec_false fact157) (dec_false fact70) (dec_false fact158) (dec_false fact73) (dec_false fact159) (dec_false fact81) (dec_false fact85) (dec_false fact88) (dec_false fact91) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), inferInstance, ⟨fact96, fact64⟩, realises22⟩
-- 0000010000010000000100000000000: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact160, fact161, fact162, fact163, fact165, fact170, fact171, fact172, fact173, fact174, fact175, fact180, fact164, fact181, fact182, fact183, fact184, fact185, fact187, fact189, fact191, fact192, fact201, fact202, fact203, fact206, fact205, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (526368 : Nat).testBit i.val) :=
  Core.mk_realises 526368 (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact180) (dec_false fact164) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact187) (dec_true fact189) (dec_false fact191) (dec_false fact192) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact206) (dec_false fact205) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526368 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact219, fact222⟩, realises26⟩
-- 0000011100011000000100000001111: sum(complete-erdos-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact223, fact224, fact230, fact231, fact232, fact234, fact235, fact240, fact241, fact245, fact246, fact248, fact252, fact253, fact254, fact257, fact261, fact262, fact263, fact264, fact265, fact266, fact269, fact270, fact272, fact276, fact275, fact280, fact284, fact289, fact295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  Core.mk_realises 2013796576 (dec_false fact223) (dec_false fact224) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact234) (dec_true fact235) (dec_true fact240) (dec_false fact241) (dec_false fact245) (dec_false fact246) (dec_true fact248) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact257) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact269) (dec_false fact270) (dec_false fact272) (dec_false fact276) (dec_false fact275) (dec_true fact280) (dec_true fact284) (dec_true fact289) (dec_true fact295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact296, fact297⟩, realises130⟩
-- 0000011110011000110100000111111: sum(cantor-set, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact306, fact308, fact309, fact310, fact311, fact314, fact315, fact316, fact318, fact322, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact337, fact340, fact342, fact344, fact346, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  Core.mk_realises 2114656736 (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_true fact304) (dec_true fact306) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact318) (dec_true fact322) (dec_true fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact337) (dec_true fact340) (dec_true fact342) (dec_true fact344) (dec_true fact346) (dec_true fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact351, fact352⟩, realises170⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact353, fact356, fact358, fact359, fact363, fact169, fact190, fact239, fact307, fact198, fact200, fact179, fact251, fact364, fact365, fact317, fact321, fact324, fact186, fact188, fact366, fact367, fact368, fact369, fact370, fact371, fact339, fact279, fact283, fact288, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact353) (dec_false fact356) (dec_false fact358) (dec_false fact359) (dec_false fact363) (dec_true fact169) (dec_true fact190) (dec_true fact239) (dec_true fact307) (dec_true fact198) (dec_false fact200) (dec_true fact179) (dec_true fact251) (dec_false fact364) (dec_false fact365) (dec_false fact317) (dec_true fact321) (dec_true fact324) (dec_false fact186) (dec_true fact188) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_true fact339) (dec_true fact279) (dec_true fact283) (dec_true fact288) (dec_true fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨fact218, fact221⟩, realises171⟩
-- 0000011110011001110100000111111: sum(cantor-set, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) := ⟨fact374, fact379, fact380, fact388, fact389, fact390, fact372, fact391, fact392, fact393, fact373, fact394, fact395, fact396, fact397, fact381, fact398, fact399, fact400, fact403, fact404, fact405, fact406, fact407, fact408, fact376, fact409, fact410, fact411, fact412, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (ℕ))) = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  Core.mk_realises 2114689504 (dec_false fact374) (dec_false fact379) (dec_false fact380) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_true fact372) (dec_true fact391) (dec_true fact392) (dec_false fact393) (dec_false fact373) (dec_true fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_true fact381) (dec_true fact398) (dec_true fact399) (dec_false fact400) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact376) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (ℕ))), inferInstance, ⟨fact414, fact415⟩, realises174⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact416, fact418, fact357, fact419, fact420, fact168, fact177, fact238, fact236, fact176, fact199, fact178, fact250, fact421, fact422, fact211, fact320, fact323, fact401, fact402, fact423, fact424, fact425, fact426, fact427, fact193, fact338, fact278, fact282, fact287, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact416) (dec_false fact418) (dec_false fact357) (dec_false fact419) (dec_false fact420) (dec_true fact168) (dec_true fact177) (dec_true fact238) (dec_true fact236) (dec_true fact176) (dec_false fact199) (dec_true fact178) (dec_true fact250) (dec_false fact421) (dec_false fact422) (dec_true fact211) (dec_true fact320) (dec_true fact323) (dec_false fact401) (dec_true fact402) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact193) (dec_true fact338) (dec_true fact278) (dec_true fact282) (dec_true fact287) (dec_true fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨fact217, fact220⟩, realises175⟩
-- 0000011110011000110100100111111: sum(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) := ⟨fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact451, fact452, fact453, fact456, fact457, fact458, fact459, fact460, fact461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ)) = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  Core.mk_realises 2118851040 (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_true fact434) (dec_true fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_true fact445) (dec_false fact446) (dec_true fact447) (dec_false fact448) (dec_false fact449) (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_true fact456) (dec_true fact457) (dec_true fact458) (dec_true fact459) (dec_true fact460) (dec_true fact461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ)), inferInstance, ⟨fact462, fact463⟩, realises180⟩
-- 0000011110011000110011110111111: product(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (¬(PreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) := ⟨fact465, fact467, fact468, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact482, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact492, fact493, fact494, fact495, fact498, fact499, fact501, fact502, fact503, fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((ℕ → Bool) × (ℕ)) = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  Core.mk_realises 2129861088 (dec_false fact465) (dec_false fact467) (dec_false fact468) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_true fact474) (dec_true fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_true fact480) (dec_false fact482) (dec_false fact484) (dec_false fact485) (dec_true fact486) (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_true fact492) (dec_true fact493) (dec_true fact494) (dec_false fact495) (dec_true fact498) (dec_true fact499) (dec_true fact501) (dec_true fact502) (dec_true fact503) (dec_true fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (ℕ)), inferInstance, ⟨fact506, fact507⟩, realises183⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared02.fact44, Shared02.fact45, Shared02.fact62, fact508, fact509, Shared02.fact76, Shared02.fact68, Shared02.fact67, Shared02.fact65, Shared02.fact56, Shared02.fact33, Shared02.fact69, Shared02.fact55, Shared02.fact46, Shared02.fact54, Shared02.fact38, Shared02.fact63, Shared02.fact73, Shared02.fact64, Shared02.fact57, Shared02.fact60, Shared02.fact37, Shared02.fact49, Shared02.fact36, Shared02.fact71, Shared02.fact41, Shared02.fact50, Shared02.fact52, Shared02.fact53, Shared02.fact51, Shared02.fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared02.fact44) (dec_false Shared02.fact45) (dec_true Shared02.fact62) (dec_false fact508) (dec_false fact509) (dec_true Shared02.fact76) (dec_true Shared02.fact68) (dec_true Shared02.fact67) (dec_true Shared02.fact65) (dec_true Shared02.fact56) (dec_true Shared02.fact33) (dec_true Shared02.fact69) (dec_true Shared02.fact55) (dec_false Shared02.fact46) (dec_false Shared02.fact54) (dec_false Shared02.fact38) (dec_true Shared02.fact63) (dec_true Shared02.fact73) (dec_false Shared02.fact64) (dec_true Shared02.fact57) (dec_true Shared02.fact60) (dec_true Shared02.fact37) (dec_true Shared02.fact49) (dec_true Shared02.fact36) (dec_false Shared02.fact71) (dec_true Shared02.fact41) (dec_true Shared02.fact50) (dec_true Shared02.fact52) (dec_true Shared02.fact53) (dec_true Shared02.fact51) (dec_true Shared02.fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared02.fact39, Shared02.fact47⟩, realises187⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
