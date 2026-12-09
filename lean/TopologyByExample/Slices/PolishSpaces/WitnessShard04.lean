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
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.CompleteErdosInfinity := by
  have h3 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  exact h3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (ℕ → ℕ) := by
  have h6 : Nonempty (ℕ → ℕ) := inferInstance
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.RSWSpace := by
  have h8 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := by
  have h7 : Nonempty (ℕ → ℕ) := condition1
  let : Nonempty (ℕ → ℕ) := h7
  have h9 : Nonempty TopologyByExample.RSWSpace := condition2
  let : Nonempty TopologyByExample.RSWSpace := h9
  have h5 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty (sp3) := by
  have h4 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h4
  have h10 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h10
  have h2 : Nonempty (sp3) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nonempty (ℕ → Bool) := by
  have h13 : Nonempty (ℕ → Bool) := inferInstance
  exact h13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h14 : Nonempty (ℕ → Bool) := condition5
  let : Nonempty (ℕ → Bool) := h14
  have h12 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h12
private theorem fact7 : ¬(PreconnectedSpace (sp0)) :=
  have _h11 : Nonempty (sp3) := condition4
  have _h15 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact8 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h18 : Nonempty (sp3) := condition4
  have _h19 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact9 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h23 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h24 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic40 _ _ _ Shared03.fact25 («conditional_rule.product-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact10 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic99 _ _ _ fact9 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact11 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact12 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic34 _ _ _ Shared00.fact6 Shared00.fact370 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact13 : BaireSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact14 : T1Space ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic34 _ _ _ Shared00.fact33 Shared00.fact385 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact15 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic40 _ _ _ Shared00.fact45 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact16 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h40 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h41 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic175 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact30 fact13 fact14 fact15 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact17 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic99 _ _ _ fact16 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact18 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact19 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic34 _ _ _ Shared00.fact56 Shared00.fact386 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact20 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic34 _ _ _ Shared03.fact31 fact19 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact21 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic98 _ _ _ fact20 Shared01.fact470 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact22 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h53 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h54 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic40 _ _ _ Shared03.fact30 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact23 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic99 _ _ _ fact22 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact24 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h59 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h60 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic40 _ _ _ Shared03.fact32 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact25 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic99 _ _ _ fact24 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h65 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h66 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic40 _ _ _ Shared03.fact33 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact27 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h71 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h72 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic40 _ _ _ Shared03.fact14 («conditional_rule.product-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic99 _ _ _ fact28 («conditional_rule.sum-scattered» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact30 : ¬(DiscreteTopology (sp3)) :=
  have _h77 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic39 _ _ Shared03.fact15 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact31 : ¬(DiscreteTopology (sp0)) :=
  propLogic99 _ _ _ fact30 («conditional_rule.sum-discrete» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact32 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic101 _ _ _ Shared01.fact468 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact33 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact8 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact34 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact35 : ¬(CompactSpace (sp3)) :=
  have _h88 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h89 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic40 _ _ _ Shared03.fact3 («conditional_rule.product-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact36 : ¬(CompactSpace (sp0)) :=
  propLogic99 _ _ _ fact35 («conditional_rule.sum-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact37 : ¬(LocallyCompactSpace (sp3)) :=
  have _h94 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h95 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic47 _ _ _ Shared03.fact24 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact38 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ fact37 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact39 : ¬(SigmaCompactSpace (sp3)) :=
  have _h100 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h101 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic40 _ _ _ Shared03.fact2 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact40 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic99 _ _ _ fact39 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact41 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic101 _ _ _ Shared01.fact467 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact42 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic40 _ _ _ Shared03.fact20 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact43 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic100 _ _ _ fact42 Shared01.fact465 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact44 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h111 : Nonempty (sp3) := condition4
  have _h112 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6
  propLogic176 _ _ _ _ _ fact37 Shared01.fact466 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact45 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact46 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic34 _ _ _ Shared00.fact19 Shared00.fact374 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact47 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic34 _ _ _ Shared03.fact29 fact46 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact48 : TopologyByExample.NowhereLocallyCompactSpace (sp3) :=
  propLogic167 _ _ _ Shared03.fact27 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact49 : TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic34 _ _ _ Shared00.fact43 Shared00.fact382 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact50 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h126 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h127 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic177 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact13 Shared03.fact21 fact49 fact46 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact51 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic178 _ _ _ _ _ _ _ _ _ _ fact47 Shared01.fact469 fact48 Shared01.fact466 fact50 («conditional_rule.sum-nlc-lc-symmetry» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact53 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h134 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h135 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic47 _ _ _ Shared03.fact28 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact54 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic117 _ _ _ fact53 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact55 : SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic34 _ _ _ Shared00.fact27 Shared00.fact375 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact56 : SecondCountableTopology (sp3) :=
  propLogic34 _ _ _ Shared03.fact13 fact55 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact57 : SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic56 _ _ _ Shared02.fact20 Shared01.fact363 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact58 : SecondCountableTopology (sp0) :=
  propLogic98 _ _ _ fact56 fact57 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact59 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h149 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h150 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic47 _ _ _ Shared03.fact16 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact60 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic99 _ _ _ fact59 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h153 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h138 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact58 fact60 h153
  exact h138
private theorem fact62 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h157 : Nonempty (ℕ → ℕ) := condition1
  have _h158 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic51 _ _ _ Shared00.fact380 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact63 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h160 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h161 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic51 _ _ _ fact62 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact64 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic99 _ _ _ fact63 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact65 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h167 : Nonempty (ℕ → ℕ) := condition1
  have _h168 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic51 _ _ _ Shared00.fact379 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact66 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h170 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h171 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic51 _ _ _ fact65 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact67 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ fact66 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact68 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h177 : Nonempty (ℕ → ℕ) := condition1
  have _h178 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic51 _ _ _ Shared00.fact377 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact69 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h180 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h181 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic51 _ _ _ fact68 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact70 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ fact69 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact71 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h187 : Nonempty (ℕ → ℕ) := condition1
  have _h188 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic51 _ _ _ Shared00.fact376 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact72 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h190 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h191 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic51 _ _ _ fact71 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact73 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ fact72 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact74 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic34 _ _ _ Shared03.fact4 fact12 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic98 _ _ _ fact74 Shared01.fact464 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic98 _ _ _ fact47 Shared01.fact469 («conditional_rule.sum-separable» (X := (sp3)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact77 : ¬(PreconnectedSpace (sp2)) :=
  have _h201 : Nonempty (ℕ → Bool) := condition5
  have _h202 : Nonempty (sp3) := condition4
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact78 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h205 : Nonempty (ℕ → Bool) := condition5
  have _h206 : Nonempty (sp3) := condition4
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact79 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic152 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact80 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact81 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic153 _ _ _ fact16 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact82 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact83 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic151 _ _ _ Shared02.fact63 fact20 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact84 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic153 _ _ _ fact22 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact85 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic153 _ _ _ fact24 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact86 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic153 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact87 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic152 _ _ _ Shared02.fact56 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact88 : ¬(DiscreteTopology (sp2)) :=
  propLogic152 _ _ _ Shared02.fact29 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact89 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic34 _ _ _ Shared00.fact50 Shared00.fact383 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact90 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic34 _ _ _ Shared03.fact26 fact89 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact91 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic151 _ _ _ Shared02.fact54 fact90 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact92 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact93 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact94 : ¬(CompactSpace (sp2)) :=
  propLogic153 _ _ _ fact35 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact95 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic153 _ _ _ fact37 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact96 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic153 _ _ _ fact39 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact97 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic152 _ _ _ Shared02.fact48 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact98 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic179 _ _ _ Shared02.fact30 fact42 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact99 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h249 : Nonempty (ℕ → Bool) := condition5
  have _h250 : Nonempty (sp3) := condition4
  propLogic165 _ _ _ _ _ Shared02.fact61 fact22 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact101 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic180 _ _ _ _ _ _ _ _ _ _ Shared02.fact58 fact47 Shared02.fact43 fact48 fact50 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact103 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic174 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact104 : SecondCountableTopology (sp2) :=
  propLogic151 _ _ _ Shared02.fact20 fact56 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact105 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic153 _ _ _ fact59 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h265 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h260 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact104 fact105 h265
  exact h260
private theorem fact107 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic153 _ _ _ fact63 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact108 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic153 _ _ _ fact66 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact109 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic153 _ _ _ fact69 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact110 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic153 _ _ _ fact72 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact111 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic151 _ _ _ Shared02.fact3 fact74 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact112 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic151 _ _ _ Shared02.fact58 fact47 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp3)))
private theorem fact113 : ¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h280 : Nonempty (ℕ → ℕ) := condition1
  have _h281 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic40 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact114 : ¬(PreconnectedSpace (sp3)) :=
  have _h283 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h284 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic33 _ _ _ fact113 («conditional_rule.product-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact115 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h287 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h288 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic40 _ _ _ Shared03.fact11 («conditional_rule.product-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact116 : ¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h293 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic39 _ _ Shared00.fact30 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact117 : ¬(Subsingleton ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact118 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic138 _ _ _ Shared03.fact19 fact117 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact119 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact118 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact120 : ¬(ContractibleSpace (sp3)) :=
  propLogic40 _ _ _ Shared03.fact12 («conditional_rule.product-contractible» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact121 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic47 _ _ _ Shared00.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact122 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic51 _ _ _ fact121 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact123 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h306 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h307 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact21 fact49 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact124 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact123 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact125 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h314 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h313 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact56 fact59 h314
  exact h313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition127 : Nonempty ℕ := by
  have h318 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h318
  have h317 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h318
    exact (inferInstance))
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition128 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h319 : Nonempty ℕ := condition127
  let : Nonempty ℕ := h319
  have h316 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h316
private theorem fact129 : ¬(PreconnectedSpace (sp1)) :=
  have _h320 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition128
  have _h321 : Nonempty (sp3) := condition4
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact130 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h324 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition128
  have _h325 : Nonempty (sp3) := condition4
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact131 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic101 _ _ _ fact9 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact132 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact133 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic101 _ _ _ fact16 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact134 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact135 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic98 _ _ _ Shared02.fact417 fact20 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact136 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic101 _ _ _ fact22 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact137 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic101 _ _ _ fact24 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic101 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic101 _ _ _ fact28 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact140 : ¬(DiscreteTopology (sp1)) :=
  propLogic101 _ _ _ fact30 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact141 : TopologyByExample.PunctiformSpace (sp1) :=
  propLogic98 _ _ _ Shared02.fact404 fact90 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact142 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact143 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact144 : ¬(CompactSpace (sp1)) :=
  propLogic101 _ _ _ fact35 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact145 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic101 _ _ _ fact37 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact146 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic101 _ _ _ fact39 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact147 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact402 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact148 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic158 _ _ _ Shared02.fact394 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact149 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h364 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition128
  have _h365 : Nonempty (sp3) := condition4
  propLogic182 _ _ _ _ _ Shared02.fact415 fact22 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact150 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact149 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact151 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic183 _ _ _ _ _ _ _ Shared02.fact410 fact56 Shared02.fact405 Shared02.fact389 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact152 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact153 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic119 _ _ _ fact53 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact154 : SecondCountableTopology (sp1) :=
  propLogic98 _ _ _ Shared02.fact410 fact56 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact155 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic101 _ _ _ fact59 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h380 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h375 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact154 fact155 h380
  exact h375
private theorem fact157 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic101 _ _ _ fact63 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact158 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic101 _ _ _ fact66 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact159 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic101 _ _ _ fact69 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact160 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic101 _ _ _ fact72 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact161 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic98 _ _ _ Shared02.fact383 fact74 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
private theorem fact162 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic98 _ _ _ Shared02.fact412 fact47 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition163 : Nonempty TopologyByExample.CompleteErdos := by
  have h394 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h394
private theorem fact164 : ¬(PreconnectedSpace (sp4)) :=
  have _h395 : Nonempty TopologyByExample.CompleteErdos := condition163
  have _h396 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition128
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact165 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h399 : Nonempty TopologyByExample.CompleteErdos := condition163
  have _h400 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition128
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact166 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact167 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact168 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
private theorem fact169 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact170 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic78 _ _ _ fact167 fact169 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
private theorem fact171 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic152 _ _ _ fact170 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact172 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact173 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact172 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact174 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact175 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic151 _ _ _ fact174 Shared02.fact417 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact176 : TotallyDisconnectedSpace (sp4) :=
  propLogic151 _ _ _ fact167 Shared02.fact415 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact177 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic184 _ _ _ Shared02.fact100 Shared02.fact113 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact178 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact177 Shared01.fact162 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
private theorem fact179 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic98 _ _ _ fact178 Shared02.fact102 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact180 : TotallySeparatedSpace (sp4) :=
  propLogic151 _ _ _ fact166 fact179 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic152 _ _ _ fact168 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact182 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact183 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact184 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic23 _ _ _ fact183 fact168 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact185 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic152 _ _ _ fact184 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact186 : ¬(DiscreteTopology (sp4)) :=
  propLogic152 _ _ _ fact169 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact187 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.CompleteErdos)))
private theorem fact188 : TopologyByExample.PunctiformSpace (sp4) :=
  propLogic151 _ _ _ fact187 Shared02.fact404 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact189 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)))
private theorem fact190 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic151 _ _ _ fact189 Shared02.fact393 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact191 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact165 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact192 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact193 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
private theorem fact194 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact193 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact195 : ¬(CompactSpace (sp4)) :=
  propLogic152 _ _ _ fact194 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact196 : T2Space TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
private theorem fact197 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic185 _ _ _ _ fact196 fact167 fact168 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact198 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact199 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic152 _ _ _ fact198 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact200 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic152 _ _ _ fact193 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact201 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic153 _ _ _ Shared02.fact402 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact202 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic154 _ _ _ Shared02.fact394 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact203 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic186 _ _ _ _ _ _ _ _ _ _ _ _ _ fact169 Shared02.fact394 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact204 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact205 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact206 : SecondCountableTopology TopologyByExample.CompleteErdos :=
  propLogic9 _ _ _ fact183 fact205 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact207 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic173 _ _ _ _ _ _ _ fact206 Shared02.fact410 Shared02.fact405 Shared02.fact389 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact208 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact209 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_rigid
private theorem fact210 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic174 _ _ _ fact209 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact211 : SecondCountableTopology (sp4) :=
  propLogic151 _ _ _ fact206 Shared02.fact410 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact212 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_embeddableInRealLine
private theorem fact213 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic152 _ _ _ fact212 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h485 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h480 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact211 fact213 h485
  exact h480
private theorem fact215 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_dimAtMostOne
private theorem fact216 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic151 _ _ _ fact215 Shared02.fact387 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact217 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact218 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic151 _ _ _ fact217 Shared02.fact391 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact219 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
private theorem fact220 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic22 _ _ _ _ fact217 fact206 fact219 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact221 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic151 _ _ _ fact220 Shared02.fact385 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact222 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
private theorem fact223 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
private theorem fact224 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic20 _ _ _ _ fact206 fact223 fact220 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact225 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic151 _ _ _ fact224 Shared02.fact419 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact226 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic151 _ _ _ fact182 Shared02.fact383 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact227 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic151 _ _ _ fact205 Shared02.fact412 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact228 : ¬(PreconnectedSpace (sp5)) :=
  have _h511 : Nonempty (ℕ → Bool) := condition5
  have _h512 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition128
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact229 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h515 : Nonempty (ℕ → Bool) := condition5
  have _h516 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition128
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact230 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic152 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact231 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact231 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact233 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact63 Shared02.fact417 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact234 : TotallyDisconnectedSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact61 Shared02.fact415 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact235 : TotallySeparatedSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact66 fact179 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact236 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic98 _ _ _ fact177 Shared02.fact100 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact237 : ZeroDimensionalSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact18 fact236 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact238 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic152 _ _ _ Shared02.fact56 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact239 : ¬(DiscreteTopology (sp5)) :=
  propLogic152 _ _ _ Shared02.fact29 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact240 : TopologyByExample.PunctiformSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact54 Shared02.fact404 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact241 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic151 _ _ _ Shared02.fact39 Shared02.fact393 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact242 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact229 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact243 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact244 : ¬(CompactSpace (sp5)) :=
  propLogic153 _ _ _ Shared02.fact373 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact245 : LocallyCompactSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact43 Shared02.fact397 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact246 : SigmaCompactSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact47 Shared02.fact414 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact247 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic152 _ _ _ Shared02.fact48 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact248 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic154 _ _ _ Shared02.fact394 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact249 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic186 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact29 Shared02.fact394 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact250 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact249 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact251 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic173 _ _ _ _ _ _ _ Shared02.fact20 Shared02.fact410 Shared02.fact405 Shared02.fact389 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact252 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact253 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic174 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact254 : SecondCountableTopology (sp5) :=
  propLogic151 _ _ _ Shared02.fact20 Shared02.fact410 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact255 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact398 Shared02.fact110 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact256 : T1Space (sp5) :=
  propLogic151 _ _ _ Shared02.fact24 fact255 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h573 : (ZeroDimensionalSpace (sp5)) → (SecondCountableTopology (sp5)) → (T1Space (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp5
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp5) := h1
      let : SecondCountableTopology (sp5) := h2
      let : T1Space (sp5) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)
    have h566 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic12 (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) (T1Space (sp5)) (ZeroDimensionalSpace (sp5)) fact237 fact254 fact256 h573
    exact h566
private theorem fact258 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic187 _ _ _ _ _ _ _ _ Shared02.fact68 Shared02.fact75 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact259 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic98 _ _ _ fact258 Shared02.fact85 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact260 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic151 _ _ _ Shared02.fact33 fact259 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact261 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact35 Shared02.fact387 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact262 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact36 Shared02.fact391 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact263 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact34 Shared02.fact385 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact264 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact67 Shared02.fact419 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact265 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact3 Shared02.fact383 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact266 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic151 _ _ _ Shared02.fact58 Shared02.fact412 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact267 : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic103 _ _ _ Shared02.fact415 Shared02.fact389 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact268 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic5 _ _ Shared02.fact79 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact269 : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic119 _ _ _ fact268 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact270 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact405 fact269 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact271 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact405 fact269 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact272 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ Shared02.fact374 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact273 : ParacompactSpace ℕ :=
  propLogic4 _ _ Shared02.fact93 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
private theorem fact274 : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic98 _ _ _ fact272 fact273 («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact275 : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic79 _ _ _ _ fact274 Shared02.fact405 Shared02.fact373 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact276 : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact277 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic13 _ _ _ fact259 Shared02.fact373 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact278 : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic188 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact388 Shared02.fact92 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact279 : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact280 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic183 _ _ _ _ _ _ _ Shared02.fact409 Shared02.fact107 Shared02.fact377 Shared02.fact388 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact281 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact282 : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic119 _ _ _ Shared02.fact106 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h625 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h624 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic12 (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) fact236 Shared02.fact410 fact255 h625
    exact h624
private theorem fact284 : TotallyDisconnectedSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact61 Shared02.fact399 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact285 : ¬(DiscreteTopology (sp6)) :=
  propLogic40 _ _ _ Shared02.fact29 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact286 : ¬(PreconnectedSpace (sp6)) :=
  propLogic103 _ _ _ fact284 fact285 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h634 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint (ℕ)
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h633 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic189 (CompactSpace (OnePoint (ℕ))) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared02.fact8 Shared02.fact374 Shared02.fact9 Shared02.fact407 h634
    exact h633
private theorem fact288 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic190 _ _ _ Shared03.fact80 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
private theorem fact289 : ¬(LocallyPathConnectedSpace (sp6)) :=
  propLogic40 _ _ _ fact288 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) := by
  have h639 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp6)) → (LocallyPathConnectedSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp6) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp6))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp6))
  have h632 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) := propLogic32 (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (LocallyPathConnectedSpace (sp6)) (TopologyByExample.PathPreconnectedSpace (sp6)) fact287 fact289 h639
  exact h632
private theorem fact291 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic40 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact292 : CompactSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact8 Shared02.fact374 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact293 : NormalSpace (ℕ → Bool) :=
  propLogic4 _ _ Shared02.fact10 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
private theorem fact294 : NormalSpace (sp6) :=
  propLogic56 _ _ _ fact293 Shared01.fact154 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact295 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic5 _ _ Shared03.fact79 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
private theorem fact296 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact295 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
private theorem fact297 : ¬(TopologyByExample.StronglyConnectedSpace (sp6)) :=
  propLogic47 _ _ _ fact296 («conditional_rule.sum-strongly-connected-summands» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact298 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic191 _ _ _ _ fact292 fact294 fact297 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp6)))
private theorem fact299 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact298 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact300 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact63 Shared02.fact416 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact301 : TotallySeparatedSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact66 fact178 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact302 : ZeroDimensionalSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact18 fact177 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact303 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic40 _ _ _ Shared02.fact56 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact304 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact54 Shared02.fact403 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact305 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic56 _ _ _ Shared02.fact39 Shared02.fact392 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact306 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact307 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact308 : LocallyCompactSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact43 Shared02.fact396 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact309 : SigmaCompactSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact47 Shared02.fact413 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact310 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic40 _ _ _ Shared02.fact48 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact311 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic57 _ _ _ Shared01.fact147 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact312 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic155 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact29 Shared01.fact147 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact313 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact314 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic173 _ _ _ _ _ _ _ Shared02.fact20 Shared02.fact409 Shared02.fact377 Shared02.fact388 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact316 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic47 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact317 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic56 _ _ _ Shared02.fact33 fact258 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact318 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact35 Shared02.fact386 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact319 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact36 Shared02.fact390 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact320 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact34 Shared02.fact384 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact321 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact67 Shared02.fact418 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact322 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact3 Shared02.fact382 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact323 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact58 Shared02.fact411 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact324 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic103 _ _ _ Shared02.fact399 Shared02.fact388 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact325 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogic192 _ _ _ Shared02.fact416 Shared01.fact160 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact326 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic193 _ _ _ _ Shared02.fact374 Shared02.fact375 Shared01.fact160 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact327 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic5 _ _ fact326 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact328 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact329 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic5 _ _ fact324 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact330 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic78 _ _ _ Shared02.fact377 Shared02.fact388 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact331 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem fact332 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic194 _ _ _ Shared02.fact406 Shared02.fact388 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact333 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic6 _ _ fact331 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (OnePoint (ℕ))))
private theorem fact334 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ Shared01.fact439 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact335 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ fact334 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact336 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact63 Shared02.fact111 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact337 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact66 Shared02.fact102 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact338 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact18 Shared02.fact100 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact339 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic40 _ _ _ Shared02.fact56 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact340 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact54 Shared02.fact104 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact341 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact39 Shared02.fact90 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact342 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h743 : Nonempty (ℕ → Bool) := condition5
  have _h744 : Nonempty ℕ := condition127
  propLogic136 _ _ _ Shared02.fact44 Shared02.fact97 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact343 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact342 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact344 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact343 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact345 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h753 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h752 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic12 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact338 Shared01.fact455 Shared01.fact459 h753
    exact h752
private theorem fact347 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact33 Shared02.fact85 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact348 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact35 Shared02.fact87 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact349 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact36 Shared02.fact88 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact350 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact34 Shared02.fact86 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact351 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact67 Shared02.fact112 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact352 : ¬(PreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h765 : Nonempty (ℕ → Bool) := condition5
  have _h766 : Nonempty ℕ := condition127
  propLogic40 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact353 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h769 : Nonempty (ℕ → Bool) := condition5
  have _h770 : Nonempty ℕ := condition127
  propLogic40 _ _ _ Shared02.fact15 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact354 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic138 _ _ _ Shared02.fact60 Shared02.fact78 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact355 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic5 _ _ fact354 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact356 : TotallySeparatedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic34 _ _ _ Shared02.fact66 Shared02.fact102 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact357 : TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic34 _ _ _ Shared02.fact54 Shared02.fact104 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact358 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h781 : Nonempty (ℕ → Bool) := condition5
  have _h782 : Nonempty ℕ := condition127
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact39 Shared02.fact75 Shared02.fact103 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact359 : ¬(ContractibleSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic40 _ _ _ Shared02.fact16 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact360 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ))) :=
  propLogic47 _ _ _ Shared02.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact361 : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic34 _ _ _ Shared02.fact28 Shared02.fact95 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact362 : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic34 _ _ _ Shared02.fact5 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact363 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ)) :=
  propLogic34 _ _ _ Shared02.fact0 Shared02.fact71 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact364 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic34 _ _ _ Shared02.fact24 Shared02.fact110 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h797 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h794 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic12 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) Shared00.fact179 Shared00.fact207 fact364 h797
    exact h794
private theorem fact366 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic12 _ _ _ _ Shared00.fact179 Shared00.fact207 fact364 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact367 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogic6 _ _ Shared02.fact79 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ)))
private theorem fact368 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic79 _ _ _ _ fact273 Shared02.fact91 Shared02.fact73 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
-- 0000010000000000000000000000000: sum(product(complete-erdos-dispersion-space, product(baire-space, rsw-space)), sum(cantor-set, pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(PreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact7, fact8, fact10, fact11, fact18, fact21, fact23, fact25, fact27, fact29, fact31, fact32, fact17, fact33, fact34, fact36, fact38, fact40, fact41, fact43, fact44, fact45, fact51, fact52, fact54, fact61, fact60, fact64, fact67, fact70, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (32 : Nat).testBit i.val) :=
  Core.mk_realises 32 (dec_false fact7) (dec_false fact8) (dec_false fact10) (dec_false fact11) (dec_false fact18) (dec_true fact21) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_false fact32) (dec_false fact17) (dec_false fact33) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact51) (dec_false fact52) (dec_false fact54) (dec_false fact61) (dec_false fact60) (dec_false fact64) (dec_false fact67) (dec_false fact70) (dec_false fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact75, fact76⟩, realises5⟩
-- 0000010000010000000000000000000: sum(cantor-set, product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact77, fact78, fact79, fact80, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact91, fact81, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact106, fact105, fact107, fact108, fact109, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (2080 : Nat).testBit i.val) :=
  Core.mk_realises 2080 (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact82) (dec_true fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact91) (dec_false fact81) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact106) (dec_false fact105) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact111, fact112⟩, realises6⟩
-- 0000010000010000001000000000000: product(complete-erdos-dispersion-space, product(baire-space, rsw-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) := ⟨fact114, fact115, fact9, fact118, fact119, fact20, fact22, fact24, fact26, fact28, fact30, fact90, fact16, fact120, fact122, fact35, fact37, fact39, fact48, fact42, fact123, fact124, fact50, fact125, fact53, fact126, fact59, fact63, fact66, fact69, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) = (fun i ↦ (264224 : Nat).testBit i.val) :=
  Core.mk_realises 264224 (dec_false fact114) (dec_false fact115) (dec_false fact9) (dec_false fact118) (dec_false fact119) (dec_true fact20) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_true fact90) (dec_false fact16) (dec_false fact120) (dec_false fact122) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_true fact48) (dec_false fact42) (dec_false fact123) (dec_false fact124) (dec_false fact50) (dec_false fact125) (dec_false fact53) (dec_false fact126) (dec_false fact59) (dec_false fact63) (dec_false fact66) (dec_false fact69) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), inferInstance, ⟨fact74, fact47⟩, realises22⟩
-- 0000010000010000000100000000000: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact129, fact130, fact131, fact132, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact133, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact156, fact155, fact157, fact158, fact159, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (526368 : Nat).testBit i.val) :=
  Core.mk_realises 526368 (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_false fact133) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact156) (dec_false fact155) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526368 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact161, fact162⟩, realises26⟩
-- 0000011100011000000100000001111: sum(complete-erdos-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact164, fact165, fact171, fact172, fact173, fact175, fact176, fact180, fact181, fact185, fact186, fact188, fact190, fact191, fact192, fact195, fact199, fact200, fact201, fact202, fact203, fact204, fact207, fact208, fact210, fact214, fact213, fact216, fact218, fact221, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  Core.mk_realises 2013796576 (dec_false fact164) (dec_false fact165) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact175) (dec_true fact176) (dec_true fact180) (dec_false fact181) (dec_false fact185) (dec_false fact186) (dec_true fact188) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact195) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact207) (dec_false fact208) (dec_false fact210) (dec_false fact214) (dec_false fact213) (dec_true fact216) (dec_true fact218) (dec_true fact221) (dec_true fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact226, fact227⟩, realises130⟩
-- 0000011110011000110100000111111: sum(cantor-set, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact257, fact260, fact261, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  Core.mk_realises 2114656736 (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_true fact234) (dec_true fact235) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_true fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact257) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact265, fact266⟩, realises170⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact267, fact270, Shared02.fact401, fact271, fact275, Shared02.fact417, Shared02.fact415, fact179, fact236, Shared02.fact405, Shared02.fact389, Shared02.fact404, Shared02.fact393, fact276, fact277, Shared02.fact373, Shared02.fact397, Shared02.fact414, Shared02.fact402, Shared02.fact394, fact278, fact279, fact280, fact281, fact282, fact283, fact259, Shared02.fact387, Shared02.fact391, Shared02.fact385, Shared02.fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact267) (dec_false fact270) (dec_false Shared02.fact401) (dec_false fact271) (dec_false fact275) (dec_true Shared02.fact417) (dec_true Shared02.fact415) (dec_true fact179) (dec_true fact236) (dec_true Shared02.fact405) (dec_false Shared02.fact389) (dec_true Shared02.fact404) (dec_true Shared02.fact393) (dec_false fact276) (dec_false fact277) (dec_false Shared02.fact373) (dec_true Shared02.fact397) (dec_true Shared02.fact414) (dec_false Shared02.fact402) (dec_true Shared02.fact394) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_true fact259) (dec_true Shared02.fact387) (dec_true Shared02.fact391) (dec_true Shared02.fact385) (dec_true Shared02.fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨Shared02.fact383, Shared02.fact412⟩, realises171⟩
-- 0000011110011001110100000111111: sum(cantor-set, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) := ⟨fact286, fact290, fact291, fact298, fact299, fact300, fact284, fact301, fact302, fact303, fact285, fact304, fact305, fact306, fact307, fact292, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact287, fact317, fact318, fact319, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (ℕ))) = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  Core.mk_realises 2114689504 (dec_false fact286) (dec_false fact290) (dec_false fact291) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_true fact284) (dec_true fact301) (dec_true fact302) (dec_false fact303) (dec_false fact285) (dec_true fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_true fact292) (dec_true fact308) (dec_true fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact287) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320) (dec_true fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (ℕ))), inferInstance, ⟨fact322, fact323⟩, realises174⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact324, fact325, Shared02.fact400, fact326, fact327, Shared02.fact416, Shared02.fact399, fact178, fact177, Shared02.fact377, Shared02.fact388, Shared02.fact403, Shared02.fact392, fact328, fact329, Shared02.fact374, Shared02.fact396, Shared02.fact413, Shared01.fact146, Shared01.fact147, fact330, fact331, fact332, fact333, Shared01.fact156, Shared02.fact407, fact258, Shared02.fact386, Shared02.fact390, Shared02.fact384, Shared02.fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact324) (dec_false fact325) (dec_false Shared02.fact400) (dec_false fact326) (dec_false fact327) (dec_true Shared02.fact416) (dec_true Shared02.fact399) (dec_true fact178) (dec_true fact177) (dec_true Shared02.fact377) (dec_false Shared02.fact388) (dec_true Shared02.fact403) (dec_true Shared02.fact392) (dec_false fact328) (dec_false fact329) (dec_true Shared02.fact374) (dec_true Shared02.fact396) (dec_true Shared02.fact413) (dec_false Shared01.fact146) (dec_true Shared01.fact147) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false Shared01.fact156) (dec_true Shared02.fact407) (dec_true fact258) (dec_true Shared02.fact386) (dec_true Shared02.fact390) (dec_true Shared02.fact384) (dec_true Shared02.fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨Shared02.fact382, Shared02.fact411⟩, realises175⟩
-- 0000011110011000110100100111111: sum(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) := ⟨Shared01.fact439, Shared01.fact440, Shared01.fact453, fact334, fact335, fact336, Shared01.fact463, fact337, fact338, fact339, Shared01.fact445, fact340, fact341, Shared01.fact441, Shared01.fact446, Shared01.fact435, Shared01.fact452, Shared01.fact458, Shared01.fact454, Shared01.fact449, fact342, fact343, Shared01.fact444, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ)) = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  Core.mk_realises 2118851040 (dec_false Shared01.fact439) (dec_false Shared01.fact440) (dec_false Shared01.fact453) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_true Shared01.fact463) (dec_true fact337) (dec_true fact338) (dec_false fact339) (dec_false Shared01.fact445) (dec_true fact340) (dec_true fact341) (dec_false Shared01.fact441) (dec_false Shared01.fact446) (dec_false Shared01.fact435) (dec_true Shared01.fact452) (dec_true Shared01.fact458) (dec_false Shared01.fact454) (dec_true Shared01.fact449) (dec_false fact342) (dec_false fact343) (dec_true Shared01.fact444) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_true fact349) (dec_true fact350) (dec_true fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ)), inferInstance, ⟨Shared01.fact437, Shared01.fact456⟩, realises180⟩
-- 0000011110011000110011110111111: product(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (¬(PreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) := ⟨fact352, fact353, Shared00.fact193, fact354, fact355, Shared00.fact220, Shared00.fact217, fact356, Shared00.fact179, Shared00.fact206, Shared00.fact181, fact357, fact358, fact359, fact360, Shared00.fact145, Shared00.fact190, Shared00.fact212, Shared00.fact202, Shared00.fact183, fact361, fact362, Shared00.fact172, fact363, Shared00.fact204, fact365, fact366, Shared00.fact180, Shared00.fact182, Shared00.fact176, Shared00.fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((ℕ → Bool) × (ℕ)) = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  Core.mk_realises 2129861088 (dec_false fact352) (dec_false fact353) (dec_false Shared00.fact193) (dec_false fact354) (dec_false fact355) (dec_true Shared00.fact220) (dec_true Shared00.fact217) (dec_true fact356) (dec_true Shared00.fact179) (dec_false Shared00.fact206) (dec_false Shared00.fact181) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false Shared00.fact145) (dec_true Shared00.fact190) (dec_true Shared00.fact212) (dec_false Shared00.fact202) (dec_false Shared00.fact183) (dec_true fact361) (dec_true fact362) (dec_true Shared00.fact172) (dec_true fact363) (dec_false Shared00.fact204) (dec_true fact365) (dec_true fact366) (dec_true Shared00.fact180) (dec_true Shared00.fact182) (dec_true Shared00.fact176) (dec_true Shared00.fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (ℕ)), inferInstance, ⟨Shared00.fact149, Shared00.fact210⟩, realises183⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared02.fact79, Shared02.fact80, Shared02.fact97, fact367, fact368, Shared02.fact111, Shared02.fact103, Shared02.fact102, Shared02.fact100, Shared02.fact91, Shared02.fact68, Shared02.fact104, Shared02.fact90, Shared02.fact81, Shared02.fact89, Shared02.fact73, Shared02.fact98, Shared02.fact108, Shared02.fact99, Shared02.fact92, Shared02.fact95, Shared02.fact72, Shared02.fact84, Shared02.fact71, Shared02.fact106, Shared02.fact76, Shared02.fact85, Shared02.fact87, Shared02.fact88, Shared02.fact86, Shared02.fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared02.fact79) (dec_false Shared02.fact80) (dec_true Shared02.fact97) (dec_false fact367) (dec_false fact368) (dec_true Shared02.fact111) (dec_true Shared02.fact103) (dec_true Shared02.fact102) (dec_true Shared02.fact100) (dec_true Shared02.fact91) (dec_true Shared02.fact68) (dec_true Shared02.fact104) (dec_true Shared02.fact90) (dec_false Shared02.fact81) (dec_false Shared02.fact89) (dec_false Shared02.fact73) (dec_true Shared02.fact98) (dec_true Shared02.fact108) (dec_false Shared02.fact99) (dec_true Shared02.fact92) (dec_true Shared02.fact95) (dec_true Shared02.fact72) (dec_true Shared02.fact84) (dec_true Shared02.fact71) (dec_false Shared02.fact106) (dec_true Shared02.fact76) (dec_true Shared02.fact85) (dec_true Shared02.fact87) (dec_true Shared02.fact88) (dec_true Shared02.fact86) (dec_true Shared02.fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared02.fact74, Shared02.fact82⟩, realises187⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
