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
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := (ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp1 := (ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
private noncomputable abbrev sp2 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp3 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)
private noncomputable abbrev sp4 := (ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)
private theorem fact0 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact262 Shared02.fact91 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact1 : PreconnectedSpace (sp0) :=
  propLogic33 _ _ _ fact0 Shared02.fact287 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact261 Shared02.fact90 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic33 _ _ _ fact2 Shared02.fact286 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact280 Shared02.fact104 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : LocallyConnectedSpace (sp0) :=
  propLogic33 _ _ _ fact4 Shared02.fact309 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
private theorem fact7 : ¬(Subsingleton (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have h16 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h16
  have h17 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h17
  have _h15 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic133 _ _ _ fact7 Shared02.fact294 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h24 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h25 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic134 _ _ _ Shared02.fact106 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h28 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h28
  have h29 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h29
  have _h27 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h30 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic69 _ _ _ fact10 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h34 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h35 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic134 _ _ _ Shared02.fact112 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h38 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h38
  have h39 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h39
  have _h37 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h40 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic69 _ _ _ fact12 («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h44 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h45 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic134 _ _ _ Shared02.fact113 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(TotallySeparatedSpace (sp0)) :=
  have h48 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h48
  have h49 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h49
  have _h47 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h50 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic69 _ _ _ fact14 («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h54 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h55 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic134 _ _ _ Shared02.fact114 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h58 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h58
  have h59 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h59
  have _h57 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h60 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic69 _ _ _ fact16 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h64 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h65 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic134 _ _ _ Shared02.fact109 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h68 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h68
  have h69 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h69
  have _h67 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h70 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic69 _ _ _ fact18 («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h74 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic38 _ _ Shared03.fact269 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact21 : ¬(DiscreteTopology (sp0)) :=
  have _h76 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic67 _ _ fact20 («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact22 : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h80 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h81 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic135 _ _ _ Shared02.fact107 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact23 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h84 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h84
  have h85 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h85
  have _h83 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h86 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact22 («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : TopologyByExample.KCSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared02.fact96 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact25 : TopologyByExample.WellFilteredSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact26 : BaireSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  have _h94 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h95 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic136 _ _ _ _ _ _ _ Shared03.fact254 Shared02.fact103 fact25 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact27 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact290 Shared02.fact97 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact28 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic134 _ _ _ Shared02.fact99 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact29 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h102 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h102
  have h103 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h103
  have _h101 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h104 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ _ _ fact26 fact27 fact28 Shared02.fact315 («conditional_rule.product-cds-polish-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
private theorem fact31 : ContractibleSpace (sp0) :=
  propLogic79 _ _ _ fact30 Shared02.fact285 («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic66 _ _ _ fact6 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h112 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h113 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic134 _ _ _ Shared02.fact88 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact34 : ¬(CompactSpace (sp0)) :=
  have h116 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h116
  have h117 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h117
  have _h115 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h118 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic69 _ _ _ fact33 («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(LocallyCompactSpace (sp0)) :=
  have h122 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h122
  have h123 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h123
  have _h121 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h124 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact308 («conditional_rule.product-locally-compact-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(SigmaCompactSpace (sp0)) :=
  have h128 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h128
  have h129 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h129
  have _h127 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h130 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic65 _ _ _ Shared02.fact280 («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic137 _ _ _ Shared03.fact282 Shared02.fact105 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact38 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic70 _ _ _ fact37 Shared02.fact310 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic69 _ _ _ fact28 («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact289 Shared02.fact96 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact41 : T2Space (sp0) :=
  propLogic33 _ _ _ fact40 Shared02.fact314 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ _ fact41 fact35 fact38 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact43 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact44 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact288 Shared02.fact111 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact45 : SecondCountableTopology (sp0) :=
  propLogic33 _ _ _ fact44 Shared02.fact291 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact46 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact253 Shared02.fact89 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact47 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic33 _ _ _ fact46 Shared02.fact278 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : BaireSpace (sp0) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact49 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic46 _ _ _ _ _ fact1 fact45 fact48 fact42 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact51 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h162 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h163 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic135 _ _ _ Shared02.fact108 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact52 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h166 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h166
  have h167 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h167
  have _h165 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h168 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact51 («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact53 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h173 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h173
  have h174 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h174
  have _h172 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h175 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic133 _ _ _ fact10 Shared02.fact311 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h177 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h170 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact45 fact53 h177
  exact h170
private theorem fact55 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h180 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h180
  have h181 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h181
  have _h179 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h182 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact55 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact57 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h186 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h186
  have h187 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h187
  have _h185 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h188 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact300 («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact58 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h192 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h192
  have h193 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h193
  have _h191 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h194 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact298 («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact59 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h198 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h198
  have h199 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h199
  have _h197 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h200 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact297 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact60 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact287 Shared02.fact110 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact61 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic33 _ _ _ fact60 Shared02.fact289 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(PreconnectedSpace (sp1)) :=
  have _h207 : Nonempty (ℕ → ℕ) := inferInstance
  have h209 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h209
  have h210 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h210
  have _h208 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact63 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h213 : Nonempty (ℕ → ℕ) := inferInstance
  have h215 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h215
  have h216 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h216
  have _h214 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact64 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact398 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact65 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact66 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
private theorem fact67 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic83 _ _ _ fact66 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact68 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact67 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact69 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic83 _ _ _ fact10 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact70 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic83 _ _ _ fact12 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact71 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic83 _ _ _ fact14 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic83 _ _ _ fact16 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact73 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact402 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact74 : ¬(DiscreteTopology (sp1)) :=
  propLogic85 _ _ _ Shared03.fact380 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact75 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic83 _ _ _ fact22 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact76 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact77 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact78 : ¬(CompactSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact359 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact79 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact395 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact80 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact408 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact81 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic83 _ _ _ fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact82 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic110 _ _ _ Shared02.fact44 fact28 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact83 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h255 : Nonempty (ℕ → ℕ) := inferInstance
  have h257 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h257
  have h258 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h258
  have _h256 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic120 _ _ _ Shared03.fact398 fact4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact84 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact85 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact278 Shared02.fact103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact86 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact87 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic138 _ _ _ _ _ _ _ _ _ _ Shared03.fact368 fact60 Shared03.fact371 fact85 fact86 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact88 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact84 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact89 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic112 _ _ _ Shared02.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact90 : SecondCountableTopology (sp1) :=
  propLogic84 _ _ _ Shared03.fact387 fact44 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact91 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
private theorem fact92 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic83 _ _ _ fact91 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h275 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h270 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact90 fact92 h275
  exact h270
private theorem fact94 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic83 _ _ _ fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact95 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
private theorem fact96 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact390 fact95 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact97 : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact264 Shared02.fact93 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact98 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact375 fact97 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact99 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact281 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact100 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact101 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact102 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ _ fact44 fact101 fact97 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact103 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact423 fact102 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact363 fact46 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact105 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact368 fact60 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact106 : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic133 _ _ _ Shared03.fact268 Shared02.fact98 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact107 : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact108 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ Shared03.fact276 Shared02.fact101 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact109 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact110 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact109 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact111 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact110 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h309 : (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) → (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * - 
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1 h2
    let : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
  have h308 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) fact44 fact91 h309
  exact h308
private theorem fact113 : ¬(PreconnectedSpace (sp4)) :=
  have h312 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h312
  have h313 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h313
  have _h311 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have h315 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h315
  have _h314 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h315
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact114 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h319 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h319
  have h320 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h320
  have _h318 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have h322 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h322
  have _h321 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h322
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact115 : LocallyConnectedSpace (sp4) :=
  propLogic79 _ _ _ fact4 Shared02.fact73 («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact116 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact113 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact117 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic69 _ _ _ fact66 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact118 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact117 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact119 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ fact10 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact120 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ fact12 («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact121 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic69 _ _ _ fact14 («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ fact16 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact123 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic69 _ _ _ fact18 («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact124 : ¬(DiscreteTopology (sp4)) :=
  propLogic69 _ _ _ fact20 («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact125 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic69 _ _ _ fact22 («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact126 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact127 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact113 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact128 : ¬(CompactSpace (sp4)) :=
  propLogic69 _ _ _ fact33 («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact129 : LocallyCompactSpace (sp4) :=
  propLogic79 _ _ _ fact85 Shared02.fact74 («conditional_rule.sum-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact130 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ fact108 Shared02.fact78 («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact131 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic69 _ _ _ fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact132 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic82 _ _ _ Shared02.fact69 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact133 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h362 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h362
  have h363 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h363
  have _h361 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have h365 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h365
  have _h364 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h365
    exact (inferInstance))
  propLogic139 _ _ _ _ _ fact12 Shared02.fact41 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact134 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact135 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic101 _ _ _ _ _ _ _ _ _ _ fact60 Shared03.fact367 fact28 Shared03.fact356 fact86 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact136 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact134 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact137 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic66 _ _ _ fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact138 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ fact44 Shared03.fact386 («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact139 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic69 _ _ _ fact91 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h380 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h375 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact138 fact139 h380
  exact h375
private theorem fact141 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic69 _ _ _ fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact142 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact95 Shared02.fact67 («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact143 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact97 Shared02.fact65 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact144 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact102 Shared02.fact79 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact145 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ fact46 Shared03.fact362 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact146 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ fact60 Shared03.fact367 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact147 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic23 _ _ _ Shared00.fact114 Shared00.fact129 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact148 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact149 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_hasCountableDispersionSet
private theorem fact150 : LocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic13 _ _ _ Shared00.fact118 Shared00.fact120 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact151 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
private theorem fact152 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact153 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic46 _ _ _ _ _ Shared00.fact123 Shared00.fact142 Shared00.fact119 fact151 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact154 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact155 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_embeddableInRealLine
private theorem fact156 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic47 _ _ _ _ _ Shared00.fact134 Shared00.fact118 Shared00.fact128 fact149 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact157 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact156 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact158 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic22 _ _ _ _ fact157 Shared00.fact142 Shared00.fact118 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact159 : PerfectlyNormalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ Shared00.fact117 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact160 : CompletelyNormalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact161 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic19 _ _ _ _ Shared00.fact142 fact160 fact158 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact162 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h418 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h419 : Nonempty (ℕ → Bool) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact163 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h422 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h423 : Nonempty (ℕ → Bool) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact164 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact165 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic85 _ _ _ Shared00.fact110 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact166 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic3 _ _ _ Shared03.fact348 fact165 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact167 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic85 _ _ _ Shared00.fact109 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact168 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic85 _ _ _ Shared00.fact111 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact169 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic85 _ _ _ Shared00.fact113 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact170 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic83 _ _ _ Shared03.fact199 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact171 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic83 _ _ _ Shared03.fact184 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact172 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic85 _ _ _ Shared00.fact103 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact173 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact174 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact162 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact175 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic84 _ _ _ Shared03.fact307 Shared03.fact178 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact176 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic83 _ _ _ Shared03.fact194 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact177 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h452 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h453 : Nonempty (ℕ → Bool) := inferInstance
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact77 Shared03.fact204 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact178 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact179 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact180 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic114 _ _ _ Shared03.fact197 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact181 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic140 _ _ _ _ _ Shared03.fact307 Shared03.fact178 Shared00.fact97 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact182 : ¬(PreconnectedSpace (sp3)) :=
  have h465 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h465
  have _h464 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h467 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h467
  have _h466 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h467
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact183 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h471 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h471
  have _h470 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h473 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h473
  have _h472 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h473
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact184 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic85 _ _ _ Shared03.fact341 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact185 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact186 : T1Space (sp3) :=
  propLogic84 _ _ _ Shared03.fact348 Shared02.fact31 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact187 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic85 _ _ _ fact165 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact188 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic3 _ _ _ fact186 fact187 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact189 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic85 _ _ _ fact167 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact190 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic85 _ _ _ fact168 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic85 _ _ _ fact169 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact192 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic85 _ _ _ fact170 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact193 : ¬(DiscreteTopology (sp3)) :=
  propLogic85 _ _ _ fact171 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact194 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic85 _ _ _ fact172 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact195 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic84 _ _ _ Shared03.fact331 Shared02.fact68 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact196 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact197 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact182 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact198 : ¬(CompactSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact358 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact199 : LocallyCompactSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact340 Shared02.fact74 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact200 : SigmaCompactSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact345 Shared02.fact78 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact201 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic83 _ _ _ Shared02.fact75 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact202 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic86 _ _ _ Shared02.fact69 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact203 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h515 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h515
  have _h514 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h517 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h517
  have _h516 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h517
    exact (inferInstance))
  propLogic120 _ _ _ Shared03.fact341 Shared02.fact73 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact204 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact205 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic13 _ _ _ Shared03.fact314 Shared02.fact64 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact206 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact207 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic114 _ _ _ Shared02.fact77 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact208 : SecondCountableTopology (sp3) :=
  propLogic84 _ _ _ Shared03.fact342 Shared03.fact386 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact209 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic85 _ _ _ Shared03.fact326 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h532 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h527 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact208 fact209 h532
  exact h527
private theorem fact211 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact324 Shared02.fact66 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact212 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact328 Shared02.fact67 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact213 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact322 Shared02.fact65 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact214 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact355 Shared02.fact79 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact215 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact310 Shared03.fact362 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact216 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact343 Shared03.fact367 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact217 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h546 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h548 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h548
  have _h547 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h548
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact218 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h551 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h553 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h553
  have _h552 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h553
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact219 : LocallyConnectedSpace ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared00.fact100 Shared02.fact73 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact220 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact221 : T1Space ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact347 Shared02.fact31 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ)))
private theorem fact222 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic85 _ _ _ Shared00.fact110 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact223 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ))) :=
  propLogic3 _ _ _ fact221 fact222 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact224 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic85 _ _ _ Shared00.fact109 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact225 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic85 _ _ _ Shared00.fact111 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact226 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ))) :=
  propLogic85 _ _ _ Shared00.fact113 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ))) :=
  propLogic85 _ _ _ Shared00.fact105 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact228 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ))) :=
  propLogic85 _ _ _ Shared03.fact336 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ)))
private theorem fact229 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ))) :=
  propLogic85 _ _ _ Shared00.fact103 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ)))
private theorem fact230 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact329 Shared02.fact68 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ)))
private theorem fact231 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact232 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ))) :=
  propLogic5 _ _ fact217 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact233 : ¬(CompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic83 _ _ _ Shared03.fact358 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact234 : LocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact339 Shared02.fact74 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact235 : SigmaCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact344 Shared02.fact78 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact236 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic85 _ _ _ Shared00.fact102 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact237 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ)) :=
  propLogic86 _ _ _ Shared02.fact69 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact238 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  have _h594 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have h596 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h596
  have _h595 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h596
    exact (inferInstance))
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact77 Shared02.fact41 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ)))
private theorem fact239 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact240 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact311 Shared02.fact64 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact241 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact242 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ))) :=
  propLogic112 _ _ _ Shared00.fact104 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact243 : SecondCountableTopology ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact319 Shared03.fact386 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact244 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) :=
  propLogic85 _ _ _ Shared03.fact325 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := by
  have h611 : (SecondCountableTopology ((Circle) ⊕ (ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) := by
    clear * - 
    let X : Type _ := (Circle) ⊕ (ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
  have h606 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ))) fact243 fact244 h611
  exact h606
private theorem fact246 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact315 Shared02.fact66 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ)))
private theorem fact247 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact316 Shared02.fact67 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact248 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact321 Shared02.fact65 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact249 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact351 Shared02.fact79 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact250 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact309 Shared03.fact362 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ)))
private theorem fact251 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic84 _ _ _ Shared03.fact318 Shared03.fact367 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact252 : ¬(PreconnectedSpace (sp2)) :=
  have h626 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h626
  have _h625 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h628 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h628
  have _h627 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h628
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact253 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h632 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h632
  have _h631 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h634 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h634
  have _h633 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h634
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact254 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic85 _ _ _ Shared03.fact341 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact255 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact252 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact256 : T1Space (sp2) :=
  propLogic84 _ _ _ Shared03.fact348 Shared03.fact140 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact257 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic85 _ _ _ fact165 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact258 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic3 _ _ _ fact256 fact257 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact259 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic85 _ _ _ fact167 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact260 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic85 _ _ _ fact168 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact261 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic85 _ _ _ fact169 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact262 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic85 _ _ _ fact170 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact263 : ¬(DiscreteTopology (sp2)) :=
  propLogic85 _ _ _ fact171 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact264 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic85 _ _ _ fact172 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact265 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic84 _ _ _ Shared03.fact331 Shared03.fact122 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact266 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact267 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact252 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact268 : CompactSpace (sp2) :=
  propLogic84 _ _ _ fact175 Shared03.fact107 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact269 : LocallyCompactSpace (sp2) :=
  propLogic84 _ _ _ Shared03.fact340 Shared03.fact128 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact270 : SigmaCompactSpace (sp2) :=
  propLogic84 _ _ _ Shared03.fact345 Shared03.fact137 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact271 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic83 _ _ _ Shared03.fact130 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact272 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic86 _ _ _ Shared03.fact124 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact273 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h676 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h676
  have _h675 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h678 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h678
  have _h677 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h678
    exact (inferInstance))
  propLogic120 _ _ _ Shared03.fact341 Shared03.fact129 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact273 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact275 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic13 _ _ _ Shared03.fact314 Shared03.fact116 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact276 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact274 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact277 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic114 _ _ _ Shared03.fact134 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact278 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic140 _ _ _ _ _ fact175 Shared03.fact107 fact181 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact279 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic85 _ _ _ Shared03.fact326 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact280 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic84 _ _ _ Shared03.fact324 Shared03.fact119 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact281 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic84 _ _ _ Shared03.fact328 Shared03.fact120 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact282 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic84 _ _ _ Shared03.fact322 Shared03.fact118 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact283 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic84 _ _ _ Shared03.fact355 Shared03.fact143 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact284 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic84 _ _ _ Shared03.fact310 Shared03.fact104 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact285 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic84 _ _ _ Shared03.fact343 Shared03.fact136 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact286 : ¬(PreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h705 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h707 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h707
  have _h706 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h707
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact287 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h710 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h712 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h712
  have _h711 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h712
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact288 : LocallyConnectedSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact100 Shared03.fact129 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact289 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact286 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact290 : T1Space ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact347 Shared03.fact140 («conditional_rule.sum-t1» (X := (Circle)) (Y := (Bool)))
private theorem fact291 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact110 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool))) :=
  propLogic3 _ _ _ fact290 fact291 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (Bool))))
private theorem fact293 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact109 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact294 : ¬(TotallySeparatedSpace ((Circle) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact111 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact295 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact113 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact296 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact105 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact297 : ¬(DiscreteTopology ((Circle) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact336 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (Bool)))
private theorem fact298 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact103 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (Bool)))
private theorem fact299 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact329 Shared03.fact122 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (Bool)))
private theorem fact300 : ¬(ContractibleSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact287 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact301 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool))) :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact302 : CompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact307 Shared03.fact107 («conditional_rule.sum-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact303 : LocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact339 Shared03.fact128 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact304 : SigmaCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact344 Shared03.fact137 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact305 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact102 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact306 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool)) :=
  propLogic82 _ _ _ Shared03.fact124 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact307 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool))) :=
  have _h753 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have h755 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h755
  have _h754 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h755
    exact (inferInstance))
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact77 Shared03.fact131 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (Bool)))
private theorem fact308 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact307 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact309 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool)) :=
  propLogic33 _ _ _ Shared03.fact311 Shared03.fact116 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact310 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact308 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact311 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared00.fact104 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact312 : ¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared03.fact307 Shared03.fact107 Shared00.fact97 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact313 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact325 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (Bool)))
private theorem fact314 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact315 Shared03.fact119 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (Bool)))
private theorem fact315 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact316 Shared03.fact120 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact316 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact321 Shared03.fact118 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact317 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact351 Shared03.fact143 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact318 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact309 Shared03.fact104 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (Bool)))
private theorem fact319 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact318 Shared03.fact136 («conditional_rule.sum-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact320 : ¬(PreconnectedSpace ((Circle) × (ℕ))) :=
  have _h782 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h784 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h784
  have _h783 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h784
    exact (inferInstance))
  propLogic83 _ _ _ Shared03.fact397 («conditional_rule.product-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact321 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ))) :=
  have _h787 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h789 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h789
  have _h788 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h789
    exact (inferInstance))
  propLogic83 _ _ _ Shared02.fact14 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact322 : LocallyConnectedSpace ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared00.fact100 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact323 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ))) :=
  propLogic111 _ _ _ Shared00.fact92 Shared03.fact379 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact324 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ))) :=
  propLogic5 _ _ fact323 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (ℕ))))
private theorem fact325 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h798 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h800 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h800
  have _h799 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h800
    exact (inferInstance))
  propLogic85 _ _ _ Shared00.fact110 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact326 : ¬(TotallyDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h803 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h805 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h805
  have _h804 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h805
    exact (inferInstance))
  propLogic85 _ _ _ Shared00.fact109 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact327 : ¬(TotallySeparatedSpace ((Circle) × (ℕ))) :=
  have _h808 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h810 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h810
  have _h809 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h810
    exact (inferInstance))
  propLogic85 _ _ _ Shared00.fact111 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact328 : ¬(ZeroDimensionalSpace ((Circle) × (ℕ))) :=
  have _h813 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h815 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h815
  have _h814 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h815
    exact (inferInstance))
  propLogic85 _ _ _ Shared00.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact329 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ))) :=
  have _h818 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h820 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h820
  have _h819 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h820
    exact (inferInstance))
  propLogic85 _ _ _ Shared00.fact105 («conditional_rule.product-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact330 : ¬(DiscreteTopology ((Circle) × (ℕ))) :=
  have h824 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h824
  have _h823 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h824
    exact (inferInstance))
  propLogic67 _ _ Shared03.fact336 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact331 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ))) :=
  have _h827 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h829 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h829
  have _h828 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h829
    exact (inferInstance))
  propLogic112 _ _ _ Shared00.fact103 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact332 : TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ)) :=
  have _h832 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h834 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h834
  have _h833 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h834
    exact (inferInstance))
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact329 Shared03.fact366 Shared02.fact41 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact333 : ¬(ContractibleSpace ((Circle) × (ℕ))) :=
  propLogic85 _ _ _ Shared00.fact78 («conditional_rule.product-contractible» (X := (Circle)) (Y := (ℕ)))
private theorem fact334 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ))) :=
  propLogic112 _ _ _ Shared00.fact93 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact335 : ¬(CompactSpace ((Circle) × (ℕ))) :=
  have _h841 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h843 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h843
  have _h842 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h843
    exact (inferInstance))
  propLogic83 _ _ _ Shared03.fact358 («conditional_rule.product-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact336 : LocallyCompactSpace ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact339 Shared02.fact74 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact337 : SigmaCompactSpace ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact344 Shared02.fact78 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact338 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ))) :=
  propLogic110 _ _ _ Shared00.fact102 Shared02.fact75 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact339 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ))) :=
  propLogic85 _ _ _ Shared03.fact337 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (ℕ)))
private theorem fact340 : TopologyByExample.HomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact334 Shared02.fact71 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact341 : TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact333 Shared02.fact59 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact342 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic143 _ _ _ _ _ Shared03.fact311 Shared03.fact356 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (ℕ)))
private theorem fact343 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact332 Shared02.fact58 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (ℕ)))
private theorem fact344 : ¬(TopologyByExample.RigidSpace ((Circle) × (ℕ))) :=
  have _h862 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h864 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h864
  have _h863 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h864
    exact (inferInstance))
  propLogic112 _ _ _ Shared00.fact104 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact345 : ¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder) :=
  have _h867 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h869 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h869
  have _h868 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h869
    exact (inferInstance))
  propLogic116 _ _ _ _ _ Shared03.fact307 Shared00.fact97 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (ℕ)))
private theorem fact346 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ))) :=
  have _h872 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h874 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h874
  have _h873 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h874
    exact (inferInstance))
  propLogic112 _ _ _ Shared03.fact325 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact347 : RegularSpace ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact320 Shared02.fact76 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact348 : T1Space ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact347 Shared02.fact31 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact349 : TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ)) :=
  propLogic47 _ _ _ _ _ fact337 fact347 fact348 fact332 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (ℕ))))
private theorem fact350 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact351 : TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact321 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (ℕ)))
private theorem fact352 : SecondCountableTopology ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact319 Shared03.fact386 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact353 : CompletelyNormalSpace ((Circle) × (ℕ)) :=
  have h891 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h891
  have _h890 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h891
    exact (inferInstance))
  propLogic97 _ _ _ Shared03.fact356 Shared03.fact350 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (ℕ)))
private theorem fact354 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic19 _ _ _ _ fact352 fact353 fact351 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact355 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact309 Shared03.fact362 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact356 : TopologicalSpace.SeparableSpace ((Circle) × (ℕ)) :=
  propLogic13 _ _ _ Shared03.fact318 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact357 : ¬(PreconnectedSpace ((Circle) × (Bool))) :=
  have _h899 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h901 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h901
  have _h900 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h901
    exact (inferInstance))
  propLogic65 _ _ _ Shared03.fact112 («conditional_rule.product-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact358 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool))) :=
  have _h904 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h906 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h906
  have _h905 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h906
    exact (inferInstance))
  propLogic65 _ _ _ Shared03.fact113 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact359 : LocallyConnectedSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared00.fact100 Shared03.fact129 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact360 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool))) :=
  propLogic133 _ _ _ Shared00.fact92 Shared03.fact111 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact361 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool))) :=
  propLogic5 _ _ fact360 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (Bool))))
private theorem fact362 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool))) :=
  have _h915 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h917 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h917
  have _h916 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h917
    exact (inferInstance))
  propLogic69 _ _ _ Shared00.fact110 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact363 : ¬(TotallyDisconnectedSpace ((Circle) × (Bool))) :=
  have _h920 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h922 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h922
  have _h921 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h922
    exact (inferInstance))
  propLogic69 _ _ _ Shared00.fact109 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact364 : ¬(TotallySeparatedSpace ((Circle) × (Bool))) :=
  have _h925 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h927 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h927
  have _h926 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h927
    exact (inferInstance))
  propLogic69 _ _ _ Shared00.fact111 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact365 : ¬(ZeroDimensionalSpace ((Circle) × (Bool))) :=
  have _h930 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h932 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h932
  have _h931 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h932
    exact (inferInstance))
  propLogic69 _ _ _ Shared00.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact366 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool))) :=
  have _h935 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h937 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h937
  have _h936 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h937
    exact (inferInstance))
  propLogic69 _ _ _ Shared00.fact105 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact367 : ¬(DiscreteTopology ((Circle) × (Bool))) :=
  have h941 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h941
  have _h940 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h941
    exact (inferInstance))
  propLogic67 _ _ Shared03.fact336 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact368 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool))) :=
  have _h944 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h946 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h946
  have _h945 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h946
    exact (inferInstance))
  propLogic66 _ _ _ Shared00.fact103 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact369 : TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool)) :=
  have _h949 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h951 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h951
  have _h950 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h951
    exact (inferInstance))
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact329 Shared03.fact115 Shared03.fact131 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact370 : ¬(ContractibleSpace ((Circle) × (Bool))) :=
  propLogic69 _ _ _ Shared00.fact78 («conditional_rule.product-contractible» (X := (Circle)) (Y := (Bool)))
private theorem fact371 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool))) :=
  propLogic66 _ _ _ Shared00.fact93 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact372 : CompactSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact307 Shared03.fact107 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact373 : LocallyCompactSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact339 Shared03.fact128 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact374 : SigmaCompactSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact344 Shared03.fact137 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact375 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool))) :=
  propLogic70 _ _ _ Shared00.fact102 Shared03.fact130 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact376 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool))) :=
  propLogic69 _ _ _ Shared03.fact337 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Bool)))
private theorem fact377 : TopologyByExample.HomogeneousSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact334 Shared03.fact126 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact378 : TopologyByExample.BihomogeneousSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact333 Shared03.fact106 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact379 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool)) :=
  propLogic98 _ _ _ _ _ Shared03.fact311 Shared03.fact103 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (Bool)))
private theorem fact380 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact332 Shared03.fact100 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (Bool)))
private theorem fact381 : ¬(TopologyByExample.RigidSpace ((Circle) × (Bool))) :=
  have _h976 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h978 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h978
  have _h977 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h978
    exact (inferInstance))
  propLogic66 _ _ _ Shared00.fact104 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact382 : ¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder) :=
  have _h981 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h983 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h983
  have _h982 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h983
    exact (inferInstance))
  propLogic145 _ _ _ _ _ Shared03.fact307 Shared00.fact97 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Bool)))
private theorem fact383 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool))) :=
  have _h986 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h988 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h988
  have _h987 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h988
    exact (inferInstance))
  propLogic66 _ _ _ Shared03.fact325 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact384 : RegularSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact320 Shared03.fact133 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact385 : T1Space ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact347 Shared03.fact140 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact386 : TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool)) :=
  propLogic47 _ _ _ _ _ fact374 fact384 fact385 fact369 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (Bool))))
private theorem fact387 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact388 : TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact321 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Bool)))
private theorem fact389 : SecondCountableTopology ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact319 Shared03.fact135 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Bool)))
private theorem fact390 : CompletelyNormalSpace ((Circle) × (Bool)) :=
  have h1005 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1005
  have _h1004 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1005
    exact (inferInstance))
  propLogic97 _ _ _ Shared03.fact103 Shared03.fact350 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (Bool)))
private theorem fact391 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic19 _ _ _ _ fact389 fact390 fact388 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact392 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact309 Shared03.fact104 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact393 : TopologicalSpace.SeparableSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact318 Shared03.fact136 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Bool)))
-- 1110000000000100000000000000000: product(closed-half-plane, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) := ⟨fact1, fact3, fact5, fact8, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact23, fact29, fact31, fact32, fact34, fact35, fact36, fact38, fact39, fact42, fact43, fact49, fact50, fact52, fact54, fact53, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8199 : Nat).testBit i.val) :=
  Core.mk_realises 8199 (dec_true fact1) (dec_true fact3) (dec_true fact5) (dec_false fact8) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact23) (dec_false fact29) (dec_true fact31) (dec_false fact32) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact42) (dec_false fact43) (dec_false fact49) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact53) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8199 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact47, fact61⟩, realises8⟩
-- 0000000000000000000000000000111: sum(baire-space, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact62, fact63, fact64, fact65, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact67, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact87, fact88, fact89, fact93, fact92, fact94, fact96, fact98, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  Core.mk_realises 1879048192 (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact67) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact93) (dec_false fact92) (dec_false fact94) (dec_true fact96) (dec_true fact98) (dec_true fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, ⟨fact104, fact105⟩, realises70⟩
-- 1110000000000100110000000000111: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨fact0, fact2, fact4, fact106, fact107, fact10, fact12, fact14, fact16, fact18, fact20, fact22, fact66, fact30, fact6, fact33, fact85, fact108, fact37, fact28, fact109, fact110, fact86, fact111, fact51, fact112, fact91, fact55, fact95, fact97, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true fact0) (dec_true fact2) (dec_true fact4) (dec_false fact106) (dec_false fact107) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_false fact22) (dec_false fact66) (dec_true fact30) (dec_false fact6) (dec_false fact33) (dec_true fact85) (dec_true fact108) (dec_false fact37) (dec_false fact28) (dec_false fact109) (dec_false fact110) (dec_false fact86) (dec_false fact111) (dec_false fact51) (dec_false fact112) (dec_false fact91) (dec_false fact55) (dec_true fact95) (dec_true fact97) (dec_true fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨fact46, fact60⟩, realises76⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨fact113, fact114, fact115, fact116, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact117, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact140, fact139, fact141, fact142, fact143, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact117) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_true fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact140) (dec_false fact139) (dec_false fact141) (dec_true fact142) (dec_true fact143) (dec_true fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨fact145, fact146⟩, realises83⟩
-- 1100000000001111110000000001111: closed-infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedInfiniteBroom) ∧ (ContractibleSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom) ∧ (CompactSpace TopologyByExample.ClosedInfiniteBroom) ∧ (LocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) ∧ (SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedInfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom) := ⟨Shared00.fact123, Shared00.fact136, Shared00.fact125, fact147, fact148, Shared00.fact144, Shared00.fact137, Shared00.fact145, Shared00.fact146, Shared00.fact140, Shared00.fact126, Shared00.fact138, fact149, Shared00.fact124, Shared00.fact122, Shared00.fact115, fact150, Shared00.fact134, Shared00.fact135, Shared00.fact130, fact151, fact152, fact153, fact154, Shared00.fact139, Shared00.fact133, fact155, fact156, fact157, fact158, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (TopologyByExample.ClosedInfiniteBroom) = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  Core.mk_realises 2013523971 (dec_true Shared00.fact123) (dec_true Shared00.fact136) (dec_false Shared00.fact125) (dec_false fact147) (dec_false fact148) (dec_false Shared00.fact144) (dec_false Shared00.fact137) (dec_false Shared00.fact145) (dec_false Shared00.fact146) (dec_false Shared00.fact140) (dec_false Shared00.fact126) (dec_false Shared00.fact138) (dec_true fact149) (dec_true Shared00.fact124) (dec_true Shared00.fact122) (dec_true Shared00.fact115) (dec_true fact150) (dec_true Shared00.fact134) (dec_false Shared00.fact135) (dec_false Shared00.fact130) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false Shared00.fact139) (dec_false Shared00.fact133) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_true fact158) (dec_true fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedInfiniteBroom), inferInstance, ⟨Shared00.fact121, Shared00.fact143⟩, realises124⟩
-- 0000000000001001110000100001111: sum(circle, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) := ⟨fact162, fact163, Shared03.fact341, fact164, fact166, fact165, fact167, fact168, fact169, fact170, fact171, fact172, Shared03.fact331, fact173, fact174, fact175, Shared03.fact340, Shared03.fact345, fact176, Shared03.fact338, fact177, fact178, Shared03.fact314, fact179, fact180, fact181, Shared03.fact326, Shared03.fact324, Shared03.fact328, Shared03.fact322, Shared03.fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  Core.mk_realises 2017693696 (dec_false fact162) (dec_false fact163) (dec_false Shared03.fact341) (dec_false fact164) (dec_false fact166) (dec_false fact165) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true Shared03.fact331) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_true Shared03.fact340) (dec_true Shared03.fact345) (dec_false fact176) (dec_false Shared03.fact338) (dec_false fact177) (dec_false fact178) (dec_true Shared03.fact314) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false Shared03.fact326) (dec_true Shared03.fact324) (dec_true Shared03.fact328) (dec_true Shared03.fact322) (dec_true Shared03.fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared03.fact310, Shared03.fact343⟩, realises144⟩
-- 0000000000001000110100100001111: sum(sum(circle, cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨fact182, fact183, fact184, fact185, fact188, fact187, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact210, fact209, fact211, fact212, fact213, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  Core.mk_realises 2018185216 (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact188) (dec_false fact187) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_true fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_false fact210) (dec_false fact209) (dec_true fact211) (dec_true fact212) (dec_true fact213) (dec_true fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, ⟨fact215, fact216⟩, realises146⟩
-- 0010000000001000110100100001111: sum(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ))) := ⟨fact217, fact218, fact219, fact220, fact223, fact222, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact245, fact244, fact246, fact247, fact248, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((Circle) ⊕ (ℕ)) = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  Core.mk_realises 2018185220 (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact223) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact245) (dec_false fact244) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_true fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ)), inferInstance, ⟨fact250, fact251⟩, realises147⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact252, fact253, fact254, fact255, fact258, fact257, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact258) (dec_false fact257) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact284, fact285⟩, realises148⟩
-- 0010000000001001110100100001111: sum(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(PreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool))) := ⟨fact286, fact287, fact288, fact289, fact292, fact291, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((Circle) ⊕ (Bool)) = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  Core.mk_realises 2018217988 (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact292) (dec_false fact291) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_true fact315) (dec_true fact316) (dec_true fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (Bool)), inferInstance, ⟨fact318, fact319⟩, realises149⟩
-- 0010000000001000110011110001111: product(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(PreconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ))) ∧ (¬(ContractibleSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ)))) ∧ (¬(CompactSpace ((Circle) × (ℕ)))) ∧ (LocallyCompactSpace ((Circle) × (ℕ))) ∧ (SigmaCompactSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ))) := ⟨fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact349, fact350, fact351, fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((Circle) × (ℕ)) = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  Core.mk_realises 2029195268 (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_true fact349) (dec_true fact350) (dec_true fact351) (dec_true fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  ⟨((Circle) × (ℕ)), inferInstance, ⟨fact355, fact356⟩, realises151⟩
-- 0010000000001001110011110001111: product(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(PreconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool)))) ∧ (LocallyConnectedSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool)))) ∧ (¬(DiscreteTopology ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool))) ∧ (¬(ContractibleSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool)))) ∧ (CompactSpace ((Circle) × (Bool))) ∧ (LocallyCompactSpace ((Circle) × (Bool))) ∧ (SigmaCompactSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool))) := ⟨fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact386, fact387, fact388, fact391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((Circle) × (Bool)) = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  Core.mk_realises 2029228036 (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact386) (dec_true fact387) (dec_true fact388) (dec_true fact391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  ⟨((Circle) × (Bool)), inferInstance, ⟨fact392, fact393⟩, realises152⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
