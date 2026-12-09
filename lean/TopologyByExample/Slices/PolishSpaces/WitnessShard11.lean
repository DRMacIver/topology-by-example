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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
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
import TopologyByExample.Theorems.PolishSpacesClassic3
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp1 := ((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp2 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp3 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp4 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp5 := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)
private noncomputable abbrev sp6 := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp7 := (OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp8 := (ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp9 := (ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp10 := (ℕ) × (TopologyByExample.RationalTangentDisc)
private theorem fact0 : PreconnectedSpace (sp0) :=
  propLogic13 _ _ _ Shared03.fact140 Shared03.fact239 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic188 _ _ _ Shared03.fact262 Shared03.fact260 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact2 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h7 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h7
  have h8 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h8
  have _h6 : Nonempty (sp8) := inferInstance
  have _h9 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic66 _ _ _ fact1 («conditional_rule.product-path-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3 : ¬(LocallyConnectedSpace (sp0)) :=
  have h13 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h13
  have h14 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h14
  have _h12 : Nonempty (sp8) := inferInstance
  have _h15 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic66 _ _ _ Shared03.fact243 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic110 _ _ _ Shared03.fact208 Shared03.fact260 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h23 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h23
  have h24 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h24
  have _h22 : Nonempty (sp8) := inferInstance
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic68 _ _ _ Shared03.fact219 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h29 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h29
  have h30 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h30
  have _h28 : Nonempty (sp8) := inferInstance
  have _h31 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic68 _ _ _ Shared03.fact218 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact8 : ¬(TotallySeparatedSpace (sp0)) :=
  have h35 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h35
  have h36 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h36
  have _h34 : Nonempty (sp8) := inferInstance
  have _h37 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic68 _ _ _ Shared03.fact222 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact9 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h41 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h41
  have h42 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h42
  have _h40 : Nonempty (sp8) := inferInstance
  have _h43 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic68 _ _ _ Shared03.fact228 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact10 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h47 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h47
  have h48 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h48
  have _h46 : Nonempty (sp8) := inferInstance
  have _h49 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic68 _ _ _ Shared03.fact197 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(DiscreteTopology (sp0)) :=
  have _h52 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ _ Shared03.fact158 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h56 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h56
  have h57 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h57
  have _h55 : Nonempty (sp8) := inferInstance
  have _h58 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic111 _ _ _ Shared03.fact193 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h62 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h62
  have h63 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h63
  have _h61 : Nonempty (sp8) := inferInstance
  have _h64 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact131 Shared03.fact213 Shared03.fact165 Shared03.fact258 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(ContractibleSpace (sp0)) :=
  propLogic66 _ _ _ fact14 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic111 _ _ _ Shared03.fact161 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(CompactSpace (sp0)) :=
  have h74 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h74
  have h75 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h75
  have _h73 : Nonempty (sp8) := inferInstance
  have _h76 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic68 _ _ _ Shared03.fact134 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact18 : ¬(LocallyCompactSpace (sp0)) :=
  have h80 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h80
  have h81 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h81
  have _h79 : Nonempty (sp8) := inferInstance
  have _h82 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic111 _ _ _ Shared03.fact167 («conditional_rule.product-locally-compact-factors» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact19 : SigmaCompactSpace (sp0) :=
  propLogic13 _ _ _ Shared03.fact207 Shared03.fact256 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic101 _ _ _ Shared03.fact183 Shared03.fact257 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic68 _ _ _ Shared03.fact165 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h93 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h93
  have h94 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h94
  have _h92 : Nonempty (sp8) := inferInstance
  have _h95 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic68 _ _ _ Shared03.fact224 («conditional_rule.product-weakly-locally-compact» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic114 _ _ _ fact22 fact20 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact25 : SecondCountableTopology (sp0) :=
  propLogic13 _ _ _ Shared03.fact202 Shared03.fact240 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : T2Space (sp0) :=
  propLogic13 _ _ _ Shared03.fact214 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact27 : TopologyByExample.KCSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ Shared03.fact255 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact28 : TopologyByExample.WellFilteredSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact29 : BaireSpace (sp0) :=
  have h111 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h111
  have h112 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h112
  have _h110 : Nonempty (sp8) := inferInstance
  have _h113 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic234 _ _ _ _ _ _ _ Shared03.fact131 Shared03.fact242 fact28 («conditional_rule.product-baire-transfers» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic84 _ _ _ _ _ _ fact19 fact25 fact26 fact29 fact18 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact31 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h120 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h120
  have h121 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h121
  have _h119 : Nonempty (sp8) := inferInstance
  have _h122 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic111 _ _ _ Shared03.fact195 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact33 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h126 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h126
  have h127 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h127
  have _h125 : Nonempty (sp8) := inferInstance
  have _h128 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic216 _ _ _ _ _ Shared03.fact229 Shared03.fact254 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact34 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h132 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h133 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic133 _ _ _ Shared03.fact191 Shared01.fact289 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact35 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h136 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h136
  have h137 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h137
  have _h135 : Nonempty (sp8) := inferInstance
  have _h138 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic111 _ _ _ fact34 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact36 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h142 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h142
  have h143 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h143
  have _h141 : Nonempty (sp8) := inferInstance
  have _h144 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic111 _ _ _ Shared03.fact154 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h148 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h148
  have h149 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h149
  have _h147 : Nonempty (sp8) := inferInstance
  have _h150 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic111 _ _ _ Shared03.fact159 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h154 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h154
  have h155 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h155
  have _h153 : Nonempty (sp8) := inferInstance
  have _h156 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic111 _ _ _ Shared03.fact149 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h160 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h160
  have h161 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h161
  have _h159 : Nonempty (sp8) := inferInstance
  have _h162 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic111 _ _ _ Shared03.fact223 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic13 _ _ _ Shared03.fact130 Shared03.fact236 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact41 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic13 _ _ _ Shared03.fact205 Shared03.fact241 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42 : ¬(PreconnectedSpace (sp9)) :=
  have _h169 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h170 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact43 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h173 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h174 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact44 : LocallyConnectedSpace (sp9) :=
  propLogic60 _ _ _ Shared03.fact171 Shared03.fact174 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact45 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact46 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic63 _ _ _ Shared02.fact105 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact47 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact48 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact191 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact49 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact217 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact50 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact221 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact51 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact227 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact52 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact196 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact53 : ¬(DiscreteTopology (sp9)) :=
  propLogic63 _ _ _ Shared03.fact157 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact54 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact192 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact55 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact56 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact57 : ¬(CompactSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact133 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact58 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact166 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact59 : SigmaCompactSpace (sp9) :=
  propLogic60 _ _ _ Shared03.fact179 Shared03.fact206 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact60 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact181 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact61 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic81 _ _ _ Shared03.fact164 Shared01.fact281 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h213 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h214 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic235 _ _ _ _ _ Shared02.fact110 Shared03.fact166 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact64 : SecondCountableTopology (sp9) :=
  propLogic60 _ _ _ Shared03.fact143 Shared03.fact201 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact65 : T2Space (sp9) :=
  propLogic60 _ _ _ Shared03.fact177 Shared03.fact211 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact66 : BaireSpace (sp9) :=
  propLogic60 _ _ _ Shared03.fact178 Shared01.fact262 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact67 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic84 _ _ _ _ _ _ fact59 fact64 fact65 fact66 fact58 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp9)))
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact69 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic82 _ _ _ Shared03.fact194 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact70 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic63 _ _ _ Shared02.fact104 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h233 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h230 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact64 fact70 h233
  exact h230
private theorem fact72 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact153 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact73 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact152 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact74 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact148 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact75 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact147 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic60 _ _ _ Shared03.fact128 Shared03.fact129 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact77 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic60 _ _ _ Shared03.fact204 Shared03.fact200 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact78 : PreconnectedSpace (sp2) :=
  propLogic13 _ _ _ Shared03.fact140 Shared02.fact204 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic13 _ _ _ Shared03.fact187 Shared02.fact264 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact80 : ¬(LocallyConnectedSpace (sp2)) :=
  have h252 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h252
  have h253 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h253
  have _h251 : Nonempty (sp8) := inferInstance
  have _h254 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact237 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact81 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic110 _ _ _ Shared03.fact208 Shared02.fact265 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact82 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact83 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have h262 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h262
  have h263 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h263
  have _h261 : Nonempty (sp8) := inferInstance
  have _h264 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact266 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact84 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have h268 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h268
  have h269 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h269
  have _h267 : Nonempty (sp8) := inferInstance
  have _h270 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact239 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(TotallySeparatedSpace (sp2)) :=
  have h274 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h274
  have h275 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h275
  have _h273 : Nonempty (sp8) := inferInstance
  have _h276 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact268 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h280 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h280
  have h281 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h281
  have _h279 : Nonempty (sp8) := inferInstance
  have _h282 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact273 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have h286 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h286
  have h287 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h287
  have _h285 : Nonempty (sp8) := inferInstance
  have _h288 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared01.fact96 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(DiscreteTopology (sp2)) :=
  have _h291 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic80 _ _ Shared03.fact158 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact89 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have h295 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h295
  have h296 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h296
  have _h294 : Nonempty (sp8) := inferInstance
  have _h297 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic113 _ _ _ Shared02.fact253 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact90 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have h301 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h301
  have h302 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h302
  have _h300 : Nonempty (sp8) := inferInstance
  have _h303 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact131 Shared03.fact213 Shared03.fact165 Shared02.fact239 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact92 : ContractibleSpace (sp8) :=
  propLogic60 _ _ _ Shared03.fact180 fact91 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact93 : ContractibleSpace (sp2) :=
  propLogic67 _ _ _ fact92 Shared01.fact69 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic111 _ _ _ Shared03.fact161 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact95 : ¬(CompactSpace (sp2)) :=
  have h313 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h313
  have h314 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h314
  have _h312 : Nonempty (sp8) := inferInstance
  have _h315 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic68 _ _ _ Shared03.fact134 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : ¬(LocallyCompactSpace (sp2)) :=
  have h319 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h319
  have h320 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h320
  have _h318 : Nonempty (sp8) := inferInstance
  have _h321 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ Shared03.fact167 («conditional_rule.product-locally-compact-factors» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact97 : SigmaCompactSpace (sp2) :=
  propLogic13 _ _ _ Shared03.fact207 Shared02.fact212 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact98 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic101 _ _ _ Shared03.fact183 Shared01.fact91 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic66 _ _ _ Shared01.fact85 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have h332 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h332
  have h333 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h333
  have _h331 : Nonempty (sp8) := inferInstance
  have _h334 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic68 _ _ _ Shared03.fact224 («conditional_rule.product-weakly-locally-compact» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact101 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic114 _ _ _ fact100 fact98 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact102 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact101 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact103 : SecondCountableTopology (sp2) :=
  propLogic13 _ _ _ Shared03.fact202 Shared02.fact207 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : T2Space (sp2) :=
  propLogic13 _ _ _ Shared03.fact214 Shared02.fact191 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : BaireSpace (sp2) :=
  have h346 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h346
  have h347 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h347
  have _h345 : Nonempty (sp8) := inferInstance
  have _h348 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic234 _ _ _ _ _ _ _ Shared03.fact131 Shared02.fact248 Shared01.fact101 («conditional_rule.product-baire-transfers» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic84 _ _ _ _ _ _ fact97 fact103 fact104 fact105 fact96 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact102 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have h355 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h355
  have h356 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h356
  have _h354 : Nonempty (sp8) := inferInstance
  have _h357 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic113 _ _ _ Shared01.fact95 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have h361 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h361
  have h362 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h362
  have _h360 : Nonempty (sp8) := inferInstance
  have _h363 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic216 _ _ _ _ _ Shared02.fact177 Shared02.fact242 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact110 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have h367 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h367
  have h368 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h368
  have _h366 : Nonempty (sp8) := inferInstance
  have _h369 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic110 _ _ _ Shared03.fact219 Shared02.fact266 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact111 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have h373 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h373
  have h374 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h374
  have _h372 : Nonempty (sp8) := inferInstance
  have _h375 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ Shared03.fact154 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact112 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have h379 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h379
  have h380 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h380
  have _h378 : Nonempty (sp8) := inferInstance
  have _h381 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ Shared03.fact159 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact113 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have h385 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h385
  have h386 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h386
  have _h384 : Nonempty (sp8) := inferInstance
  have _h387 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ Shared03.fact149 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact114 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have h391 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h391
  have h392 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h392
  have _h390 : Nonempty (sp8) := inferInstance
  have _h393 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ Shared03.fact223 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact115 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic13 _ _ _ Shared03.fact130 Shared02.fact184 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact116 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic13 _ _ _ Shared03.fact205 Shared02.fact258 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact117 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic133 _ _ _ Shared02.fact131 Shared01.fact280 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact118 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact117 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact119 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  have _h404 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h405 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic97 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact178 Shared03.fact210 Shared03.fact164 Shared01.fact295 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic114 _ _ _ Shared03.fact224 Shared03.fact183 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp8)) (h2 := h2))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic76 _ _ _ _ _ Shared03.fact140 Shared03.fact202 Shared03.fact131 fact120 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact124 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h416 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h417 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic145 _ _ _ _ _ Shared02.fact83 Shared02.fact108 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact125 : ¬(PreconnectedSpace (sp5)) :=
  have h421 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h421
  have _h420 : Nonempty (sp9) := inferInstance
  have h423 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h423
  have _h422 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h423
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact126 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h427 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h427
  have _h426 : Nonempty (sp9) := inferInstance
  have h429 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h429
  have _h428 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h429
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact127 : LocallyConnectedSpace (sp5) :=
  propLogic67 _ _ _ fact44 Shared03.fact60 («conditional_rule.sum-locally-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact128 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact129 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic68 _ _ _ fact46 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp9)) (Y := (Bool)))
private theorem fact130 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact131 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic68 _ _ _ fact48 («conditional_rule.sum-totally-path-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact132 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic68 _ _ _ fact49 («conditional_rule.sum-totally-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact133 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic68 _ _ _ fact50 («conditional_rule.sum-totally-separated» (X := (sp9)) (Y := (Bool)))
private theorem fact134 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic68 _ _ _ fact51 («conditional_rule.sum-zero-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact135 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic68 _ _ _ fact52 («conditional_rule.sum-scattered» (X := (sp9)) (Y := (Bool)))
private theorem fact136 : ¬(DiscreteTopology (sp5)) :=
  propLogic68 _ _ _ fact53 («conditional_rule.sum-discrete» (X := (sp9)) (Y := (Bool)))
private theorem fact137 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic68 _ _ _ fact54 («conditional_rule.sum-punctiform» (X := (sp9)) (Y := (Bool)))
private theorem fact138 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact139 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact125 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact140 : ¬(CompactSpace (sp5)) :=
  propLogic68 _ _ _ fact57 («conditional_rule.sum-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact141 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic68 _ _ _ fact58 («conditional_rule.sum-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact142 : SigmaCompactSpace (sp5) :=
  propLogic67 _ _ _ fact59 Shared03.fact69 («conditional_rule.sum-sigma-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact143 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact144 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic69 _ _ _ Shared03.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h469 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h469
  have _h468 : Nonempty (sp9) := inferInstance
  have h471 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h471
  have _h470 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h471
    exact (inferInstance))
  propLogic155 _ _ _ _ _ fact49 Shared03.fact63 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp9)) (Y := (Bool)))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact147 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic158 _ _ _ _ _ _ _ _ _ _ fact77 Shared03.fact68 fact61 Shared03.fact36 fact67 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp9)) (Y := (Bool)))
private theorem fact148 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact149 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic113 _ _ _ Shared03.fact66 («conditional_rule.sum-not-rigid-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact150 : SecondCountableTopology (sp5) :=
  propLogic67 _ _ _ fact64 Shared03.fact67 («conditional_rule.sum-second-countable» (X := (sp9)) (Y := (Bool)))
private theorem fact151 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic68 _ _ _ fact70 («conditional_rule.sum-embeddable-in-real-line» (X := (sp9)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h486 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h481 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact150 fact151 h486
  exact h481
private theorem fact153 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic68 _ _ _ fact72 («conditional_rule.sum-dim-at-most-one» (X := (sp9)) (Y := (Bool)))
private theorem fact154 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic68 _ _ _ fact73 («conditional_rule.sum-finite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact155 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic68 _ _ _ fact74 («conditional_rule.sum-countable-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact156 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic68 _ _ _ fact75 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact157 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic67 _ _ _ fact76 Shared03.fact37 («conditional_rule.sum-completely-metrizable» (X := (sp9)) (Y := (Bool)))
private theorem fact158 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic67 _ _ _ fact77 Shared03.fact68 («conditional_rule.sum-separable» (X := (sp9)) (Y := (Bool)))
private theorem fact159 : ¬(PreconnectedSpace (sp10)) :=
  have h501 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h501
  have _h500 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h501
    exact (inferInstance))
  have _h502 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic63 _ _ _ Shared02.fact10 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact160 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have h506 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h506
  have _h505 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h506
    exact (inferInstance))
  have _h507 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic63 _ _ _ Shared02.fact11 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact161 : LocallyConnectedSpace (sp10) :=
  propLogic62 _ _ _ Shared02.fact25 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact162 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic133 _ _ _ Shared02.fact9 Shared01.fact280 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact163 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic5 _ _ fact162 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp10)))
private theorem fact164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have h517 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h517
  have _h516 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h517
    exact (inferInstance))
  have _h518 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ Shared01.fact289 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact165 : ¬(TotallyDisconnectedSpace (sp10)) :=
  have h522 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h522
  have _h521 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h522
    exact (inferInstance))
  have _h523 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ Shared01.fact295 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : ¬(TotallySeparatedSpace (sp10)) :=
  have h527 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h527
  have _h526 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h527
    exact (inferInstance))
  have _h528 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ Shared01.fact296 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h532 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h532
  have _h531 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h532
    exact (inferInstance))
  have _h533 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ Shared01.fact298 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  have h537 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h537
  have _h536 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h537
    exact (inferInstance))
  have _h538 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ Shared01.fact292 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : ¬(DiscreteTopology (sp10)) :=
  have h542 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h542
  have _h541 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h542
    exact (inferInstance))
  propLogic80 _ _ Shared01.fact273 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact170 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  have h546 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h546
  have _h545 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h546
    exact (inferInstance))
  have _h547 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic83 _ _ _ Shared01.fact290 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact171 : SigmaCompactSpace (sp10) :=
  propLogic62 _ _ _ Shared02.fact38 Shared03.fact206 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact172 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ Shared03.fact198 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : RegularSpace (sp10) :=
  propLogic62 _ _ _ Shared02.fact34 fact172 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : T1Space (sp10) :=
  propLogic62 _ _ _ Shared02.fact40 Shared03.fact212 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact175 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  have h560 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h560
  have _h559 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h560
    exact (inferInstance))
  have _h561 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic83 _ _ _ Shared01.fact272 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact176 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic104 _ _ _ _ _ fact171 fact173 fact174 fact175 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp10)))
private theorem fact177 : ¬(ContractibleSpace (sp10)) :=
  propLogic63 _ _ _ Shared02.fact12 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic82 _ _ _ Shared02.fact19 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : ¬(CompactSpace (sp10)) :=
  have h570 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h570
  have _h569 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h570
    exact (inferInstance))
  have _h571 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic63 _ _ _ Shared02.fact5 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(LocallyCompactSpace (sp10)) :=
  have h575 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h575
  have _h574 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h575
    exact (inferInstance))
  have _h576 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic83 _ _ _ Shared03.fact166 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact28 Shared03.fact182 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic59 _ _ _ Shared01.fact281 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact184 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have h584 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h584
  have _h583 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h584
    exact (inferInstance))
  have _h585 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic157 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact32 Shared03.fact139 fact183 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact185 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact186 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have h591 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h591
  have _h590 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h591
    exact (inferInstance))
  have _h592 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic94 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact32 Shared02.fact37 Shared03.fact139 Shared03.fact201 fact183 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact188 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  have h598 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h598
  have _h597 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h598
    exact (inferInstance))
  have _h599 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ Shared02.fact35 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact189 : SecondCountableTopology (sp10) :=
  propLogic62 _ _ _ Shared02.fact36 Shared03.fact201 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact190 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  have h606 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h606
  have _h605 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h606
    exact (inferInstance))
  have _h607 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic83 _ _ _ Shared01.fact274 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h609 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h601 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact189 fact190 h609
  exact h601
private theorem fact192 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic168 _ _ _ _ _ _ _ _ Shared02.fact0 Shared01.fact275 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic62 _ _ _ Shared02.fact16 Shared01.fact271 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact194 : CompletelyNormalSpace (sp10) :=
  have h617 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h617
  have _h616 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h617
    exact (inferInstance))
  propLogic77 _ _ _ Shared02.fact0 Shared01.fact267 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic19 _ _ _ _ fact189 fact194 fact193 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp10)))
private theorem fact196 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic62 _ _ _ Shared02.fact6 Shared03.fact129 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact197 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic62 _ _ _ Shared02.fact37 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact198 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic26 _ _ _ Shared03.fact172 Shared01.fact273 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact199 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ Shared01.fact277 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact200 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact200 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h633 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * - 
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h632 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic236 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared03.fact139 Shared03.fact200 Shared01.fact274 h633
  exact h632
private theorem fact203 : ¬(PreconnectedSpace (sp1)) :=
  have h636 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h636
  have h637 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h637
  have _h635 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h638 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact204 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h642 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h642
  have h643 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h643
  have _h641 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h644 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact205 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic68 _ _ _ Shared01.fact248 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact206 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact207 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic66 _ _ _ Shared03.fact251 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact208 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact207 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact209 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic67 _ _ _ Shared01.fact259 Shared03.fact262 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact210 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact258 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact211 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact265 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact212 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact267 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact213 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic68 _ _ _ Shared01.fact252 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact214 : ¬(DiscreteTopology (sp1)) :=
  propLogic68 _ _ _ Shared01.fact245 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact259 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact216 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact217 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact203 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact218 : ¬(CompactSpace (sp1)) :=
  propLogic68 _ _ _ Shared01.fact222 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact219 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic68 _ _ _ Shared01.fact236 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact220 : SigmaCompactSpace (sp1) :=
  propLogic67 _ _ _ Shared01.fact229 Shared03.fact256 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic68 _ _ _ Shared01.fact250 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact222 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic101 _ _ _ Shared01.fact247 Shared03.fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact223 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h684 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h684
  have h685 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h685
  have _h683 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h686 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic198 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact257 Shared03.fact239 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact224 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact225 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have h692 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h692
  have h693 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h693
  have _h691 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h694 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact254 Shared03.fact241 Shared01.fact257 Shared03.fact239 Shared01.fact237 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact226 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact224 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact227 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic111 _ _ _ Shared01.fact251 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact228 : SecondCountableTopology (sp1) :=
  propLogic67 _ _ _ Shared01.fact232 Shared03.fact240 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact229 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic66 _ _ _ Shared03.fact249 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h705 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h700 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact228 fact229 h705
  exact h700
private theorem fact231 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic67 _ _ _ Shared01.fact244 Shared03.fact245 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic67 _ _ _ Shared01.fact246 Shared03.fact246 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic67 _ _ _ Shared01.fact240 Shared03.fact247 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic67 _ _ _ Shared01.fact260 Shared03.fact266 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact235 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic67 _ _ _ Shared01.fact218 Shared03.fact236 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic67 _ _ _ Shared01.fact254 Shared03.fact241 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : ¬(PreconnectedSpace (sp6)) :=
  have h720 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h720
  have h722 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h722
  have h721 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h722
    exact (inferInstance))
  let : Nonempty ℕ := h721
  have _h719 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h723 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h727 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h727
  have h729 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h729
  have h728 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h729
    exact (inferInstance))
  let : Nonempty ℕ := h728
  have _h726 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h730 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact239 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic68 _ _ _ Shared01.fact186 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact241 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic66 _ _ _ Shared03.fact251 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact242 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact241 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact243 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact212 Shared03.fact262 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact244 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic66 _ _ _ Shared03.fact258 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic66 _ _ _ Shared03.fact265 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic66 _ _ _ Shared03.fact267 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic68 _ _ _ Shared01.fact199 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : ¬(DiscreteTopology (sp6)) :=
  propLogic68 _ _ _ Shared01.fact174 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic66 _ _ _ Shared03.fact259 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact250 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact251 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact237 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact252 : ¬(CompactSpace (sp6)) :=
  propLogic68 _ _ _ Shared01.fact137 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : LocallyCompactSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact183 Shared03.fact242 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact254 : SigmaCompactSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact205 Shared03.fact256 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic68 _ _ _ Shared01.fact195 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic101 _ _ _ Shared01.fact176 Shared03.fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h770 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h770
  have h772 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h772
  have h771 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h772
    exact (inferInstance))
  let : Nonempty ℕ := h771
  have _h769 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h773 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic198 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact209 Shared03.fact239 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact258 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact259 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h779 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h779
  have h781 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h781
  have h780 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h781
    exact (inferInstance))
  let : Nonempty ℕ := h780
  have _h778 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h782 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic220 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact203 Shared03.fact241 Shared01.fact209 Shared03.fact239 Shared03.fact244 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact261 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic111 _ _ _ Shared01.fact197 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact262 : SecondCountableTopology (sp6) :=
  propLogic67 _ _ _ Shared01.fact200 Shared03.fact240 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact263 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic66 _ _ _ Shared03.fact249 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h793 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h788 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact262 fact263 h793
  exact h788
private theorem fact265 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact173 Shared03.fact245 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact266 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact175 Shared03.fact246 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact169 Shared03.fact247 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact213 Shared03.fact266 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact141 Shared03.fact236 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic67 _ _ _ Shared01.fact203 Shared03.fact241 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : ¬(PreconnectedSpace (sp3)) :=
  have _h807 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h808 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact272 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h811 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h812 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact273 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic68 _ _ _ Shared02.fact161 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact274 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact271 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact275 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic66 _ _ _ Shared03.fact251 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact276 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact275 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact277 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact172 Shared03.fact262 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact278 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact258 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact279 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact265 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact280 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact267 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact264 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact282 : ¬(DiscreteTopology (sp3)) :=
  propLogic68 _ _ _ Shared02.fact156 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact283 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact259 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact284 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact272 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact285 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact271 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact286 : ¬(CompactSpace (sp3)) :=
  propLogic68 _ _ _ Shared02.fact146 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact287 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic68 _ _ _ Shared02.fact142 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : SigmaCompactSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact167 Shared03.fact256 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic68 _ _ _ Shared02.fact162 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact290 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic153 _ _ _ Shared02.fact160 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h851 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h852 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic198 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact171 Shared03.fact239 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact292 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact293 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic179 _ _ _ _ _ _ _ Shared02.fact165 Shared03.fact240 Shared02.fact147 Shared02.fact156 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact294 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact295 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic111 _ _ _ Shared02.fact164 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact296 : SecondCountableTopology (sp3) :=
  propLogic67 _ _ _ Shared02.fact165 Shared03.fact240 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact297 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic66 _ _ _ Shared03.fact249 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h867 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h862 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact296 fact297 h867
  exact h862
private theorem fact299 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact155 Shared03.fact245 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact157 Shared03.fact246 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact301 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact153 Shared03.fact247 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact173 Shared03.fact266 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact149 Shared03.fact236 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact304 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact166 Shared03.fact241 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact305 : ¬(PreconnectedSpace (sp4)) :=
  have h883 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h883
  have h882 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h883
    exact (inferInstance))
  let : Nonempty ℕ := h882
  have _h881 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h884 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact306 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h889 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h889
  have h888 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h889
    exact (inferInstance))
  let : Nonempty ℕ := h888
  have _h887 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h890 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact307 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic66 _ _ _ Shared03.fact243 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact308 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact305 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact309 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic66 _ _ _ Shared03.fact251 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact310 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact309 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact311 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact377 Shared03.fact262 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic66 _ _ _ Shared03.fact258 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact313 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic66 _ _ _ Shared03.fact265 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact314 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic66 _ _ _ Shared03.fact267 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact315 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic66 _ _ _ Shared03.fact264 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact316 : ¬(DiscreteTopology (sp4)) :=
  propLogic66 _ _ _ Shared03.fact248 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact317 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic66 _ _ _ Shared03.fact259 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact318 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact306 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact319 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact305 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact320 : ¬(CompactSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact357 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact321 : LocallyCompactSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact365 Shared03.fact242 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : SigmaCompactSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact374 Shared03.fact256 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact323 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic66 _ _ _ Shared03.fact257 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact324 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic153 _ _ _ Shared00.fact364 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h931 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h931
  have h930 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h931
    exact (inferInstance))
  let : Nonempty ℕ := h930
  have _h929 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h932 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic198 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact375 Shared03.fact239 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact326 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact327 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic179 _ _ _ _ _ _ _ Shared00.fact372 Shared03.fact240 Shared00.fact371 Shared00.fact361 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact328 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact326 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact329 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic113 _ _ _ Shared03.fact261 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact330 : SecondCountableTopology (sp4) :=
  propLogic67 _ _ _ Shared00.fact372 Shared03.fact240 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact331 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic66 _ _ _ Shared03.fact249 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h947 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h942 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact330 fact331 h947
  exact h942
private theorem fact333 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact360 Shared03.fact245 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact334 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact362 Shared03.fact246 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact335 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact359 Shared03.fact247 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact336 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact378 Shared03.fact266 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact337 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact358 Shared03.fact236 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact338 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact373 Shared03.fact241 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact339 : T1Space (sp7) :=
  propLogic67 _ _ _ Shared00.fact214 Shared03.fact263 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact340 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic153 _ _ _ Shared00.fact211 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact341 : ¬(DiscreteTopology (sp7)) :=
  propLogic68 _ _ _ Shared00.fact203 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact342 : ¬(Subsingleton (sp7)) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp7)))
private theorem fact343 : ¬(PreconnectedSpace (sp7)) :=
  propLogic202 _ _ _ _ fact339 fact340 fact342 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp7)))
private theorem fact344 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact223 Shared03.fact262 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact345 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  propLogic188 _ _ _ fact344 fact342 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp7)))
private theorem fact346 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic68 _ _ _ Shared00.fact216 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact347 : CompactSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact182 Shared03.fact229 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact348 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic21 _ _ _ Shared03.fact229 Shared03.fact255 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact349 : NormalSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact217 fact348 («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact350 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic87 _ _ Shared02.fact1 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact351 : ¬(TopologyByExample.ContainsBetaNat ℕ) :=
  propLogic237 _ _ Shared02.fact8 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ)))
private theorem fact352 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic80 _ _ fact351 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (ℕ)))
private theorem fact353 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic238 _ _ _ _ _ Shared00.fact182 Shared00.fact188 fact350 fact352 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem fact354 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogic5 _ _ fact353 (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (ℕ))))
private theorem fact355 : ¬(TopologyByExample.StronglyConnectedSpace (sp7)) :=
  propLogic111 _ _ _ fact354 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact356 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic187 _ _ _ _ fact347 fact349 fact355 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp7)))
private theorem fact357 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic66 _ _ _ Shared03.fact251 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact358 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact357 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact359 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact258 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact360 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact265 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact361 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact267 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact362 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact264 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact363 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact259 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact364 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact365 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact343 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact366 : LocallyCompactSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact212 Shared03.fact242 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact367 : SigmaCompactSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact222 Shared03.fact256 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact368 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic68 _ _ _ Shared00.fact210 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact369 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact211 Shared03.fact248 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact370 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact369 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact371 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic179 _ _ _ _ _ _ _ Shared00.fact191 Shared03.fact240 Shared00.fact209 Shared00.fact203 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact372 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact370 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact373 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic111 _ _ _ Shared00.fact219 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact374 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared00.fact182 Shared03.fact229 Shared03.fact254 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact375 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic66 _ _ _ Shared03.fact249 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact376 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact200 Shared03.fact245 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact377 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact205 Shared03.fact246 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact378 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact198 Shared03.fact247 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact379 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact228 Shared03.fact266 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact380 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact194 Shared03.fact236 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact381 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic67 _ _ _ Shared00.fact221 Shared03.fact241 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact0, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact23, fact24, fact30, fact31, fact32, fact33, fact35, fact36, fact37, fact38, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact0) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact23) (dec_false fact24) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact40, fact41⟩, realises10⟩
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact42, fact43, fact44, fact45, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact46, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact67, fact68, fact69, fact71, fact70, fact72, fact73, fact74, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact46) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact71) (dec_false fact70) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact76, fact77⟩, realises12⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact101, fact102, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact78) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact102) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact115, fact116⟩, realises14⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared03.fact140, Shared03.fact187, Shared03.fact175, fact117, fact118, Shared03.fact219, Shared03.fact218, Shared03.fact222, Shared03.fact228, Shared03.fact197, Shared03.fact158, Shared03.fact193, fact119, fact92, Shared03.fact161, Shared03.fact134, Shared03.fact167, Shared03.fact207, Shared03.fact183, Shared03.fact165, fact120, fact121, fact122, fact123, Shared03.fact195, fact124, fact34, Shared03.fact154, Shared03.fact159, Shared03.fact149, Shared03.fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared03.fact140) (dec_true Shared03.fact187) (dec_true Shared03.fact175) (dec_false fact117) (dec_false fact118) (dec_false Shared03.fact219) (dec_false Shared03.fact218) (dec_false Shared03.fact222) (dec_false Shared03.fact228) (dec_false Shared03.fact197) (dec_false Shared03.fact158) (dec_false Shared03.fact193) (dec_false fact119) (dec_true fact92) (dec_false Shared03.fact161) (dec_false Shared03.fact134) (dec_false Shared03.fact167) (dec_true Shared03.fact207) (dec_false Shared03.fact183) (dec_false Shared03.fact165) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false Shared03.fact195) (dec_false fact124) (dec_false fact34) (dec_false Shared03.fact154) (dec_false Shared03.fact159) (dec_false Shared03.fact149) (dec_false Shared03.fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared03.fact130, Shared03.fact205⟩, realises15⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact125, fact126, fact127, fact128, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact129, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact152, fact151, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact129) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact152) (dec_false fact151) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact157, fact158⟩, realises30⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact176, fact177, fact178, fact179, fact180, fact171, fact181, fact182, fact184, fact185, fact186, fact187, fact188, fact191, fact190, fact175, fact192, fact193, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact171) (dec_false fact181) (dec_false fact182) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact191) (dec_false fact190) (dec_false fact175) (dec_true fact192) (dec_true fact193) (dec_true fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact196, fact197⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared03.fact139, Shared03.fact138, Shared03.fact174, fact198, fact199, Shared01.fact289, Shared01.fact295, Shared01.fact296, Shared01.fact298, Shared01.fact292, Shared01.fact273, Shared01.fact290, Shared01.fact277, fact91, Shared03.fact160, Shared03.fact133, Shared03.fact166, Shared03.fact206, Shared03.fact182, Shared01.fact281, fact183, fact200, Shared03.fact199, fact201, Shared01.fact291, fact202, Shared01.fact274, Shared01.fact272, Shared01.fact275, Shared01.fact271, Shared01.fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared03.fact139) (dec_true Shared03.fact138) (dec_true Shared03.fact174) (dec_false fact198) (dec_false fact199) (dec_false Shared01.fact289) (dec_false Shared01.fact295) (dec_false Shared01.fact296) (dec_false Shared01.fact298) (dec_false Shared01.fact292) (dec_false Shared01.fact273) (dec_false Shared01.fact290) (dec_false Shared01.fact277) (dec_true fact91) (dec_false Shared03.fact160) (dec_false Shared03.fact133) (dec_false Shared03.fact166) (dec_true Shared03.fact206) (dec_false Shared03.fact182) (dec_false Shared01.fact281) (dec_false fact183) (dec_false fact200) (dec_false Shared03.fact199) (dec_false fact201) (dec_false Shared01.fact291) (dec_false fact202) (dec_false Shared01.fact274) (dec_false Shared01.fact272) (dec_true Shared01.fact275) (dec_true Shared01.fact271) (dec_true Shared01.fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared03.fact129, Shared03.fact200⟩, realises73⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact203, fact204, fact205, fact206, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact207, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact230, fact229, fact231, fact232, fact233, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact207) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact230) (dec_false fact229) (dec_true fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact235, fact236⟩, realises107⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact237, fact238, fact239, fact240, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact241, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact264, fact263, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact241) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact264) (dec_false fact263) (dec_true fact265) (dec_true fact266) (dec_true fact267) (dec_true fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact269, fact270⟩, realises112⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact271, fact272, fact273, fact274, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact275, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact298, fact297, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact275) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact298) (dec_false fact297) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact303, fact304⟩, realises132⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact305, fact306, fact307, fact308, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact309, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact332, fact331, fact333, fact334, fact335, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact309) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_true fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact332) (dec_false fact331) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact337, fact338⟩, realises135⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact343, fact345, fact346, fact356, fact358, fact344, fact359, fact360, fact361, fact362, fact341, fact363, fact357, fact364, fact365, fact347, fact366, fact367, fact368, fact340, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false fact343) (dec_false fact345) (dec_false fact346) (dec_false fact356) (dec_false fact358) (dec_true fact344) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact341) (dec_false fact363) (dec_false fact357) (dec_false fact364) (dec_false fact365) (dec_true fact347) (dec_true fact366) (dec_true fact367) (dec_false fact368) (dec_true fact340) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact380, fact381⟩, realises139⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
