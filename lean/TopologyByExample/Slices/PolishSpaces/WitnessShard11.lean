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
  propLogic13 _ _ _ Shared01.fact176 Shared03.fact222 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic187 _ _ _ Shared03.fact245 Shared03.fact243 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact2 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h7 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h7
  have h8 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h8
  have _h6 : Nonempty (sp8) := inferInstance
  have _h9 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic83 _ _ _ fact1 («conditional_rule.product-path-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3 : ¬(LocallyConnectedSpace (sp0)) :=
  have h13 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h13
  have h14 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h14
  have _h12 : Nonempty (sp8) := inferInstance
  have _h15 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic83 _ _ _ Shared03.fact226 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic111 _ _ _ Shared01.fact204 Shared03.fact243 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h23 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h23
  have h24 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h24
  have _h22 : Nonempty (sp8) := inferInstance
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic85 _ _ _ Shared01.fact210 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h29 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h29
  have h30 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h30
  have _h28 : Nonempty (sp8) := inferInstance
  have _h31 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic85 _ _ _ Shared01.fact209 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact8 : ¬(TotallySeparatedSpace (sp0)) :=
  have h35 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h35
  have h36 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h36
  have _h34 : Nonempty (sp8) := inferInstance
  have _h37 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic85 _ _ _ Shared01.fact211 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact9 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h41 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h41
  have h42 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h42
  have _h40 : Nonempty (sp8) := inferInstance
  have _h43 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic85 _ _ _ Shared01.fact213 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact10 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h47 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h47
  have h48 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h48
  have _h46 : Nonempty (sp8) := inferInstance
  have _h49 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic85 _ _ _ Shared01.fact195 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(DiscreteTopology (sp0)) :=
  have _h52 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic67 _ _ Shared01.fact179 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h56 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h56
  have h57 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h57
  have _h55 : Nonempty (sp8) := inferInstance
  have _h58 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic112 _ _ _ Shared01.fact193 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h62 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h62
  have h63 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h63
  have _h61 : Nonempty (sp8) := inferInstance
  have _h64 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic113 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact170 Shared01.fact207 Shared01.fact183 Shared03.fact241 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(ContractibleSpace (sp0)) :=
  propLogic83 _ _ _ fact14 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic112 _ _ _ Shared01.fact182 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(CompactSpace (sp0)) :=
  have h74 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h74
  have h75 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h75
  have _h73 : Nonempty (sp8) := inferInstance
  have _h76 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic85 _ _ _ Shared01.fact173 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact18 : ¬(LocallyCompactSpace (sp0)) :=
  have h80 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h80
  have h81 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h81
  have _h79 : Nonempty (sp8) := inferInstance
  have _h82 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic112 _ _ _ Shared01.fact185 («conditional_rule.product-locally-compact-factors» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact19 : SigmaCompactSpace (sp0) :=
  propLogic13 _ _ _ Shared01.fact203 Shared03.fact239 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic110 _ _ _ Shared01.fact191 Shared03.fact240 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic85 _ _ _ Shared01.fact183 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : T2Space (sp0) :=
  propLogic13 _ _ _ Shared01.fact208 Shared03.fact238 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ _ fact22 fact18 fact20 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact25 : SecondCountableTopology (sp0) :=
  propLogic13 _ _ _ Shared01.fact201 Shared03.fact223 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : TopologyByExample.KCSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ Shared03.fact238 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact27 : TopologyByExample.WellFilteredSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact28 : BaireSpace (sp0) :=
  have h105 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h105
  have h106 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h106
  have _h104 : Nonempty (sp8) := inferInstance
  have _h107 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic235 _ _ _ _ _ _ _ Shared01.fact170 Shared03.fact225 fact27 («conditional_rule.product-baire-transfers» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact29 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic108 _ _ _ _ _ _ fact19 fact25 fact22 fact28 fact18 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact30 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact31 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h114 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h114
  have h115 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h115
  have _h113 : Nonempty (sp8) := inferInstance
  have _h116 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic112 _ _ _ Shared01.fact194 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact32 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h120 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h120
  have h121 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h121
  have _h119 : Nonempty (sp8) := inferInstance
  have _h122 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic216 _ _ _ _ _ Shared03.fact212 Shared03.fact237 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact33 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h126 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h127 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic133 _ _ _ Shared01.fact96 Shared00.fact283 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact34 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h130 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h130
  have h131 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h131
  have _h129 : Nonempty (sp8) := inferInstance
  have _h132 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic112 _ _ _ fact33 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact35 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h136 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h136
  have h137 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h137
  have _h135 : Nonempty (sp8) := inferInstance
  have _h138 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic112 _ _ _ Shared01.fact178 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact36 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h142 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h142
  have h143 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h143
  have _h141 : Nonempty (sp8) := inferInstance
  have _h144 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic112 _ _ _ Shared01.fact180 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h148 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h148
  have h149 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h149
  have _h147 : Nonempty (sp8) := inferInstance
  have _h150 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic112 _ _ _ Shared01.fact177 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h154 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h154
  have h155 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h155
  have _h153 : Nonempty (sp8) := inferInstance
  have _h156 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic112 _ _ _ Shared01.fact212 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic13 _ _ _ Shared01.fact169 Shared03.fact219 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic13 _ _ _ Shared01.fact202 Shared03.fact224 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact41 : ¬(PreconnectedSpace (sp9)) :=
  have _h163 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h164 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact42 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h167 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h168 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact43 : LocallyConnectedSpace (sp9) :=
  propLogic79 _ _ _ Shared01.fact83 Shared01.fact188 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact44 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact41 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact45 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic69 _ _ _ Shared01.fact76 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact46 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact47 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact96 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact48 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact106 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact49 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact108 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact111 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact99 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact52 : ¬(DiscreteTopology (sp9)) :=
  propLogic69 _ _ _ Shared01.fact74 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact53 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact97 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact54 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact55 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact56 : ¬(CompactSpace (sp9)) :=
  propLogic65 _ _ _ Shared01.fact172 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact57 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic65 _ _ _ Shared01.fact184 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact58 : SigmaCompactSpace (sp9) :=
  propLogic79 _ _ _ Shared01.fact86 Shared01.fact197 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact59 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact87 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact60 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic70 _ _ _ Shared01.fact78 Shared00.fact275 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact61 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h207 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h208 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic236 _ _ _ _ _ Shared01.fact81 Shared01.fact184 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact62 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact63 : SecondCountableTopology (sp9) :=
  propLogic79 _ _ _ Shared01.fact65 Shared01.fact200 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact64 : T2Space (sp9) :=
  propLogic79 _ _ _ Shared01.fact85 Shared01.fact205 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact65 : BaireSpace (sp9) :=
  propLogic79 _ _ _ Shared01.fact51 Shared00.fact257 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact66 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic108 _ _ _ _ _ _ fact58 fact63 fact64 fact65 fact57 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp9)))
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact98 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact69 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic69 _ _ _ Shared01.fact75 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h227 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h224 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact63 fact69 h227
  exact h224
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact71 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact72 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact70 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact73 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact67 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact74 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact66 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic79 _ _ _ Shared01.fact50 Shared01.fact168 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic79 _ _ _ Shared01.fact100 Shared01.fact199 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact77 : PreconnectedSpace (sp2) :=
  propLogic13 _ _ _ Shared01.fact176 Shared02.fact177 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact78 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic13 _ _ _ Shared01.fact192 Shared02.fact237 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : ¬(LocallyConnectedSpace (sp2)) :=
  have h246 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h246
  have h247 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h247
  have _h245 : Nonempty (sp8) := inferInstance
  have _h248 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic83 _ _ _ Shared02.fact210 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact80 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic111 _ _ _ Shared01.fact204 Shared02.fact238 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact81 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact82 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have h256 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h256
  have h257 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h257
  have _h255 : Nonempty (sp8) := inferInstance
  have _h258 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic83 _ _ _ Shared02.fact239 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact83 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have h262 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h262
  have h263 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h263
  have _h261 : Nonempty (sp8) := inferInstance
  have _h264 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic83 _ _ _ Shared02.fact212 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact84 : ¬(TotallySeparatedSpace (sp2)) :=
  have h268 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h268
  have h269 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h269
  have _h267 : Nonempty (sp8) := inferInstance
  have _h270 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic83 _ _ _ Shared02.fact241 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h274 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h274
  have h275 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h275
  have _h273 : Nonempty (sp8) := inferInstance
  have _h276 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic83 _ _ _ Shared02.fact246 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have h280 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h280
  have h281 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h281
  have _h279 : Nonempty (sp8) := inferInstance
  have _h282 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic83 _ _ _ Shared01.fact39 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : ¬(DiscreteTopology (sp2)) :=
  have _h285 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic67 _ _ Shared01.fact179 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have h289 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h289
  have h290 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h290
  have _h288 : Nonempty (sp8) := inferInstance
  have _h291 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic114 _ _ _ Shared02.fact226 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact89 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have h295 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h295
  have h296 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h296
  have _h294 : Nonempty (sp8) := inferInstance
  have _h297 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic113 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact170 Shared01.fact207 Shared01.fact183 Shared02.fact212 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact90 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact91 : ContractibleSpace (sp8) :=
  propLogic79 _ _ _ Shared01.fact60 fact90 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact92 : ContractibleSpace (sp2) :=
  propLogic84 _ _ _ fact91 Shared01.fact12 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact93 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic112 _ _ _ Shared01.fact182 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact94 : ¬(CompactSpace (sp2)) :=
  have h307 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h307
  have h308 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h308
  have _h306 : Nonempty (sp8) := inferInstance
  have _h309 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic85 _ _ _ Shared01.fact173 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact95 : ¬(LocallyCompactSpace (sp2)) :=
  have h313 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h313
  have h314 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h314
  have _h312 : Nonempty (sp8) := inferInstance
  have _h315 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ Shared01.fact185 («conditional_rule.product-locally-compact-factors» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : SigmaCompactSpace (sp2) :=
  propLogic13 _ _ _ Shared01.fact203 Shared02.fact185 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact97 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic110 _ _ _ Shared01.fact191 Shared01.fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact98 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic83 _ _ _ Shared01.fact28 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : T2Space (sp2) :=
  propLogic13 _ _ _ Shared01.fact208 Shared02.fact164 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic115 _ _ _ _ fact99 fact95 fact97 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h3 := h3))
private theorem fact101 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact102 : SecondCountableTopology (sp2) :=
  propLogic13 _ _ _ Shared01.fact201 Shared02.fact180 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact103 : BaireSpace (sp2) :=
  have h334 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h334
  have h335 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h335
  have _h333 : Nonempty (sp8) := inferInstance
  have _h336 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic235 _ _ _ _ _ _ _ Shared01.fact170 Shared02.fact221 Shared01.fact44 («conditional_rule.product-baire-transfers» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic108 _ _ _ _ _ _ fact96 fact102 fact99 fact103 fact95 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact101 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact106 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have h343 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h343
  have h344 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h344
  have _h342 : Nonempty (sp8) := inferInstance
  have _h345 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic114 _ _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact107 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have h349 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h349
  have h350 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h350
  have _h348 : Nonempty (sp8) := inferInstance
  have _h351 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic216 _ _ _ _ _ Shared02.fact150 Shared02.fact215 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have h355 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h355
  have h356 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h356
  have _h354 : Nonempty (sp8) := inferInstance
  have _h357 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ Shared01.fact210 Shared02.fact239 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have h361 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h361
  have h362 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h362
  have _h360 : Nonempty (sp8) := inferInstance
  have _h363 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ Shared01.fact178 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact110 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have h367 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h367
  have h368 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h368
  have _h366 : Nonempty (sp8) := inferInstance
  have _h369 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ Shared01.fact180 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact111 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have h373 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h373
  have h374 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h374
  have _h372 : Nonempty (sp8) := inferInstance
  have _h375 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ Shared01.fact177 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact112 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have h379 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h379
  have h380 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h380
  have _h378 : Nonempty (sp8) := inferInstance
  have _h381 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ Shared01.fact212 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact113 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic13 _ _ _ Shared01.fact169 Shared02.fact157 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact114 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic13 _ _ _ Shared01.fact202 Shared02.fact231 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact115 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic133 _ _ _ Shared01.fact101 Shared00.fact274 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact116 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact117 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  have _h392 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h393 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact51 Shared01.fact103 Shared01.fact78 Shared00.fact289 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic115 _ _ _ _ Shared01.fact208 Shared01.fact185 Shared01.fact191 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp8)) (h3 := h3))
private theorem fact119 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact120 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic46 _ _ _ _ _ Shared01.fact176 Shared01.fact201 Shared01.fact170 fact118 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact121 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact122 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h404 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h405 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic145 _ _ _ _ _ Shared01.fact53 Shared01.fact79 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact123 : ¬(PreconnectedSpace (sp5)) :=
  have h409 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h409
  have _h408 : Nonempty (sp9) := inferInstance
  have h411 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h411
  have _h410 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h411
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact124 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h415 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h415
  have _h414 : Nonempty (sp9) := inferInstance
  have h417 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h417
  have _h416 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h417
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact125 : LocallyConnectedSpace (sp5) :=
  propLogic84 _ _ _ fact43 Shared03.fact129 («conditional_rule.sum-locally-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact126 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact123 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact127 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic85 _ _ _ fact45 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp9)) (Y := (Bool)))
private theorem fact128 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact129 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic85 _ _ _ fact47 («conditional_rule.sum-totally-path-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact130 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic85 _ _ _ fact48 («conditional_rule.sum-totally-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact131 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic85 _ _ _ fact49 («conditional_rule.sum-totally-separated» (X := (sp9)) (Y := (Bool)))
private theorem fact132 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic85 _ _ _ fact50 («conditional_rule.sum-zero-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact133 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic85 _ _ _ fact51 («conditional_rule.sum-scattered» (X := (sp9)) (Y := (Bool)))
private theorem fact134 : ¬(DiscreteTopology (sp5)) :=
  propLogic85 _ _ _ fact52 («conditional_rule.sum-discrete» (X := (sp9)) (Y := (Bool)))
private theorem fact135 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic85 _ _ _ fact53 («conditional_rule.sum-punctiform» (X := (sp9)) (Y := (Bool)))
private theorem fact136 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact137 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact123 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact138 : ¬(CompactSpace (sp5)) :=
  propLogic85 _ _ _ fact56 («conditional_rule.sum-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact139 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic85 _ _ _ fact57 («conditional_rule.sum-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact140 : SigmaCompactSpace (sp5) :=
  propLogic84 _ _ _ fact58 Shared03.fact137 («conditional_rule.sum-sigma-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact141 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared03.fact130 («conditional_rule.sum-nowhere-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact142 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic86 _ _ _ Shared03.fact124 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact143 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h457 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h457
  have _h456 : Nonempty (sp9) := inferInstance
  have h459 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h459
  have _h458 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h459
    exact (inferInstance))
  propLogic155 _ _ _ _ _ fact48 Shared03.fact131 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp9)) (Y := (Bool)))
private theorem fact144 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact145 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic158 _ _ _ _ _ _ _ _ _ _ fact76 Shared03.fact136 fact60 Shared03.fact103 fact66 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp9)) (Y := (Bool)))
private theorem fact146 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact147 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic114 _ _ _ Shared03.fact134 («conditional_rule.sum-not-rigid-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact148 : SecondCountableTopology (sp5) :=
  propLogic84 _ _ _ fact63 Shared03.fact135 («conditional_rule.sum-second-countable» (X := (sp9)) (Y := (Bool)))
private theorem fact149 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic85 _ _ _ fact69 («conditional_rule.sum-embeddable-in-real-line» (X := (sp9)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h474 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h469 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact148 fact149 h474
  exact h469
private theorem fact151 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic85 _ _ _ fact71 («conditional_rule.sum-dim-at-most-one» (X := (sp9)) (Y := (Bool)))
private theorem fact152 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic85 _ _ _ fact72 («conditional_rule.sum-finite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact153 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic85 _ _ _ fact73 («conditional_rule.sum-countable-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact154 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic85 _ _ _ fact74 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact155 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic84 _ _ _ fact75 Shared03.fact104 («conditional_rule.sum-completely-metrizable» (X := (sp9)) (Y := (Bool)))
private theorem fact156 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic84 _ _ _ fact76 Shared03.fact136 («conditional_rule.sum-separable» (X := (sp9)) (Y := (Bool)))
private theorem fact157 : ¬(PreconnectedSpace (sp10)) :=
  have h489 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h489
  have _h488 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h489
    exact (inferInstance))
  have _h490 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic69 _ _ _ Shared03.fact397 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact158 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have h494 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h494
  have _h493 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h494
    exact (inferInstance))
  have _h495 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic69 _ _ _ Shared02.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact159 : LocallyConnectedSpace (sp10) :=
  propLogic33 _ _ _ Shared02.fact73 Shared01.fact188 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact160 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic133 _ _ _ Shared03.fact379 Shared00.fact274 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact161 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic5 _ _ fact160 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp10)))
private theorem fact162 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have h505 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h505
  have _h504 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h505
    exact (inferInstance))
  have _h506 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic65 _ _ _ Shared00.fact283 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact163 : ¬(TotallyDisconnectedSpace (sp10)) :=
  have h510 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h510
  have _h509 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h510
    exact (inferInstance))
  have _h511 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic65 _ _ _ Shared00.fact289 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact164 : ¬(TotallySeparatedSpace (sp10)) :=
  have h515 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h515
  have _h514 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h515
    exact (inferInstance))
  have _h516 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic65 _ _ _ Shared00.fact290 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h520 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h520
  have _h519 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h520
    exact (inferInstance))
  have _h521 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic65 _ _ _ Shared00.fact292 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  have h525 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h525
  have _h524 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h525
    exact (inferInstance))
  have _h526 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic65 _ _ _ Shared00.fact286 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact167 : ¬(DiscreteTopology (sp10)) :=
  have h530 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h530
  have _h529 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h530
    exact (inferInstance))
  propLogic67 _ _ Shared00.fact267 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  have h534 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h534
  have _h533 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h534
    exact (inferInstance))
  have _h535 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ Shared00.fact284 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : SigmaCompactSpace (sp10) :=
  propLogic33 _ _ _ Shared02.fact78 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact170 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ Shared01.fact196 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact171 : RegularSpace (sp10) :=
  propLogic33 _ _ _ Shared02.fact76 fact170 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact172 : T1Space (sp10) :=
  propLogic33 _ _ _ Shared02.fact31 Shared01.fact206 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  have h548 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h548
  have _h547 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h548
    exact (inferInstance))
  have _h549 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ Shared00.fact266 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic44 _ _ _ _ _ fact169 fact171 fact172 fact173 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp10)))
private theorem fact175 : ¬(ContractibleSpace (sp10)) :=
  propLogic69 _ _ _ Shared02.fact62 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact176 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic66 _ _ _ Shared02.fact36 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : ¬(CompactSpace (sp10)) :=
  have h558 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h558
  have _h557 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h558
    exact (inferInstance))
  have _h559 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic69 _ _ _ Shared03.fact358 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : ¬(LocallyCompactSpace (sp10)) :=
  have h563 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h563
  have _h562 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h563
    exact (inferInstance))
  have _h564 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ Shared01.fact184 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic70 _ _ _ Shared02.fact75 Shared01.fact190 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic65 _ _ _ Shared00.fact275 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact182 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have h572 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h572
  have _h571 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h572
    exact (inferInstance))
  have _h573 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic157 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact41 Shared01.fact175 fact181 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact184 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have h579 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h579
  have _h578 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h579
    exact (inferInstance))
  have _h580 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic92 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact41 Shared03.fact367 Shared01.fact175 Shared01.fact200 fact181 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact185 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact186 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  have h586 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h586
  have _h585 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h586
    exact (inferInstance))
  have _h587 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic66 _ _ _ Shared02.fact77 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : SecondCountableTopology (sp10) :=
  propLogic33 _ _ _ Shared03.fact386 Shared01.fact200 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact188 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  have h594 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h594
  have _h593 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h594
    exact (inferInstance))
  have _h595 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ Shared00.fact268 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h597 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h589 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact187 fact188 h597
  exact h589
private theorem fact190 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic167 _ _ _ _ _ _ _ _ Shared03.fact356 Shared00.fact269 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic33 _ _ _ Shared02.fact65 Shared00.fact265 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact192 : CompletelyNormalSpace (sp10) :=
  have h605 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h605
  have _h604 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h605
    exact (inferInstance))
  propLogic97 _ _ _ Shared03.fact356 Shared00.fact262 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic19 _ _ _ _ fact187 fact192 fact191 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp10)))
private theorem fact194 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic33 _ _ _ Shared03.fact362 Shared01.fact168 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic33 _ _ _ Shared03.fact367 Shared01.fact199 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact196 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic102 _ _ _ Shared01.fact186 Shared00.fact267 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact197 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ Shared00.fact271 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact198 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact181 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact199 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
private theorem fact200 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact198 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h621 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * - 
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h620 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic237 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared01.fact175 Shared01.fact199 Shared00.fact268 h621
  exact h620
private theorem fact202 : ¬(PreconnectedSpace (sp1)) :=
  have h624 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h624
  have h625 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h625
  have _h623 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h626 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact203 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h630 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h630
  have h631 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h631
  have _h629 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h632 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact204 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact191 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact205 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact202 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact206 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic83 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact207 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact206 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact208 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact210 Shared03.fact245 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact209 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic83 _ _ _ Shared03.fact241 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact210 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic83 _ _ _ Shared03.fact248 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact211 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic83 _ _ _ Shared03.fact250 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact212 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact200 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact213 : ¬(DiscreteTopology (sp1)) :=
  propLogic85 _ _ _ Shared03.fact185 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact214 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic83 _ _ _ Shared03.fact242 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact216 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact202 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact217 : ¬(CompactSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact154 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact218 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact171 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact219 : SigmaCompactSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact162 Shared03.fact239 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact220 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact196 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic110 _ _ _ Shared03.fact189 Shared03.fact236 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact222 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h672 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h672
  have h673 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h673
  have _h671 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h674 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact207 Shared03.fact222 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact223 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact224 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have h680 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h680
  have h681 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h681
  have _h679 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h682 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic198 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact203 Shared03.fact224 Shared03.fact207 Shared03.fact222 Shared03.fact172 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact225 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact226 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic112 _ _ _ Shared03.fact198 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : SecondCountableTopology (sp1) :=
  propLogic84 _ _ _ Shared03.fact166 Shared03.fact223 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact228 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic83 _ _ _ Shared03.fact232 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h693 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h688 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact227 fact228 h693
  exact h688
private theorem fact230 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact183 Shared03.fact228 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact186 Shared03.fact229 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact177 Shared03.fact230 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact211 Shared03.fact249 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact150 Shared03.fact219 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact235 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact203 Shared03.fact224 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : ¬(PreconnectedSpace (sp6)) :=
  have h708 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h708
  have h710 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h710
  have h709 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h710
    exact (inferInstance))
  let : Nonempty ℕ := h709
  have _h707 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h711 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h715 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h715
  have h717 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h717
  have h716 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h717
    exact (inferInstance))
  let : Nonempty ℕ := h716
  have _h714 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h718 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic85 _ _ _ Shared02.fact263 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact239 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact240 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic83 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact240 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact242 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact276 Shared03.fact245 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact243 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact241 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact244 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact248 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact250 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic85 _ _ _ Shared02.fact269 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : ¬(DiscreteTopology (sp6)) :=
  propLogic85 _ _ _ Shared02.fact259 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact242 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact250 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact236 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact251 : ¬(CompactSpace (sp6)) :=
  propLogic85 _ _ _ Shared02.fact248 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : LocallyCompactSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact262 Shared03.fact225 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : SigmaCompactSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact272 Shared03.fact239 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact254 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic85 _ _ _ Shared02.fact266 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic110 _ _ _ Shared02.fact261 Shared03.fact236 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h758 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h758
  have h760 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h760
  have h759 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h760
    exact (inferInstance))
  let : Nonempty ℕ := h759
  have _h757 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h761 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact273 Shared03.fact222 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact258 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h767 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h767
  have h769 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h769
  have h768 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h769
    exact (inferInstance))
  let : Nonempty ℕ := h768
  have _h766 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h770 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic220 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact271 Shared03.fact224 Shared02.fact273 Shared03.fact222 Shared03.fact227 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact259 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact260 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic112 _ _ _ Shared02.fact268 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact261 : SecondCountableTopology (sp6) :=
  propLogic84 _ _ _ Shared02.fact270 Shared03.fact223 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact262 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic83 _ _ _ Shared03.fact232 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h781 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h776 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact261 fact262 h781
  exact h776
private theorem fact264 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact258 Shared03.fact228 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact265 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact260 Shared03.fact229 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact266 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact255 Shared03.fact230 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact277 Shared03.fact249 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact249 Shared03.fact219 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact271 Shared03.fact224 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : ¬(PreconnectedSpace (sp3)) :=
  have _h795 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h796 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h799 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h800 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact272 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic85 _ _ _ Shared02.fact134 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact273 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact274 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic83 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact275 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact276 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact209 Shared03.fact245 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact277 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact241 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact278 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact248 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact279 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact250 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact280 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact247 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : ¬(DiscreteTopology (sp3)) :=
  propLogic85 _ _ _ Shared02.fact129 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact282 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact242 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact283 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact271 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact284 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact270 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact285 : ¬(CompactSpace (sp3)) :=
  propLogic85 _ _ _ Shared03.fact153 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact286 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic85 _ _ _ Shared03.fact170 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact287 : SigmaCompactSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact161 Shared03.fact239 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic85 _ _ _ Shared03.fact195 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic153 _ _ _ Shared02.fact133 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact290 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h839 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h840 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact206 Shared03.fact222 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact292 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic178 _ _ _ _ _ _ _ Shared03.fact165 Shared03.fact223 Shared03.fact147 Shared02.fact129 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact294 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic112 _ _ _ Shared02.fact137 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : SecondCountableTopology (sp3) :=
  propLogic84 _ _ _ Shared03.fact165 Shared03.fact223 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact296 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic83 _ _ _ Shared03.fact232 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h855 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h850 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact295 fact296 h855
  exact h850
private theorem fact298 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic84 _ _ _ Shared02.fact128 Shared03.fact228 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact299 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic84 _ _ _ Shared02.fact130 Shared03.fact229 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact176 Shared03.fact230 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact301 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic84 _ _ _ Shared02.fact146 Shared03.fact249 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact149 Shared03.fact219 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact303 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic84 _ _ _ Shared03.fact202 Shared03.fact224 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact304 : ¬(PreconnectedSpace (sp4)) :=
  have h871 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h871
  have h870 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h871
    exact (inferInstance))
  let : Nonempty ℕ := h870
  have _h869 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h872 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact305 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h877 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h877
  have h876 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h877
    exact (inferInstance))
  let : Nonempty ℕ := h876
  have _h875 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h878 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact306 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact226 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact307 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact308 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic83 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact308 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact310 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic84 _ _ _ Shared01.fact389 Shared03.fact245 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact311 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact241 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact248 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact250 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact314 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact247 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact315 : ¬(DiscreteTopology (sp4)) :=
  propLogic83 _ _ _ Shared03.fact231 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact316 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact242 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact317 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact305 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact318 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact304 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact319 : ¬(CompactSpace (sp4)) :=
  propLogic85 _ _ _ Shared01.fact369 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact320 : LocallyCompactSpace (sp4) :=
  propLogic84 _ _ _ Shared01.fact377 Shared03.fact225 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact321 : SigmaCompactSpace (sp4) :=
  propLogic84 _ _ _ Shared01.fact386 Shared03.fact239 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact240 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact323 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic153 _ _ _ Shared01.fact376 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact324 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h919 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h919
  have h918 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h919
    exact (inferInstance))
  let : Nonempty ℕ := h918
  have _h917 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h920 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact387 Shared03.fact222 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact324 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact326 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic178 _ _ _ _ _ _ _ Shared01.fact384 Shared03.fact223 Shared01.fact383 Shared01.fact373 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact327 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact328 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic114 _ _ _ Shared03.fact244 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : SecondCountableTopology (sp4) :=
  propLogic84 _ _ _ Shared01.fact384 Shared03.fact223 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact330 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic83 _ _ _ Shared03.fact232 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h935 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h930 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact329 fact330 h935
  exact h930
private theorem fact332 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic84 _ _ _ Shared01.fact372 Shared03.fact228 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact333 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic84 _ _ _ Shared01.fact374 Shared03.fact229 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact334 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic84 _ _ _ Shared01.fact371 Shared03.fact230 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact335 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic84 _ _ _ Shared01.fact390 Shared03.fact249 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact336 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic84 _ _ _ Shared01.fact370 Shared03.fact219 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact337 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic84 _ _ _ Shared01.fact385 Shared03.fact224 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact338 : T1Space (sp7) :=
  propLogic84 _ _ _ Shared01.fact150 Shared03.fact246 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact339 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic153 _ _ _ Shared01.fact146 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact340 : ¬(DiscreteTopology (sp7)) :=
  propLogic85 _ _ _ Shared01.fact138 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact341 : ¬(Subsingleton (sp7)) :=
  propLogic5 _ _ fact340 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp7)))
private theorem fact342 : ¬(PreconnectedSpace (sp7)) :=
  propLogic201 _ _ _ _ fact338 fact339 fact341 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp7)))
private theorem fact343 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact162 Shared03.fact245 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact344 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  propLogic187 _ _ _ fact343 fact341 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp7)))
private theorem fact345 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic85 _ _ _ Shared01.fact152 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact346 : CompactSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact112 Shared03.fact212 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact347 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic21 _ _ _ Shared03.fact212 Shared03.fact238 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact348 : NormalSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact153 fact347 («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact349 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ Shared02.fact30 Shared02.fact80 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact350 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (ℕ)) :=
  propLogic21 _ _ _ fact349 Shared01.fact161 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (ℕ))))
private theorem fact351 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogic23 _ _ _ fact350 Shared01.fact159 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact352 : ¬(TopologyByExample.StronglyConnectedSpace (sp7)) :=
  propLogic112 _ _ _ fact351 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact353 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic186 _ _ _ _ fact346 fact348 fact352 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp7)))
private theorem fact354 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic83 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact355 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact354 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact356 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact241 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact357 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact248 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact358 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact250 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact359 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact247 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact360 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact242 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact361 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact344 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact362 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact342 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact363 : LocallyCompactSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact148 Shared03.fact225 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact364 : SigmaCompactSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact158 Shared03.fact239 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact365 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic85 _ _ _ Shared01.fact145 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact366 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact146 Shared03.fact231 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact367 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact366 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact368 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic178 _ _ _ _ _ _ _ Shared01.fact156 Shared03.fact223 Shared01.fact121 Shared01.fact138 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact369 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact370 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic112 _ _ _ Shared01.fact155 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact371 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared01.fact112 Shared03.fact212 Shared03.fact237 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact372 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic83 _ _ _ Shared03.fact232 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact373 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact135 Shared03.fact228 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact374 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact140 Shared03.fact229 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact375 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact133 Shared03.fact230 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact376 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact167 Shared03.fact249 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact377 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact129 Shared03.fact219 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact378 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic84 _ _ _ Shared01.fact157 Shared03.fact224 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact0, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact23, fact24, fact29, fact30, fact31, fact32, fact34, fact35, fact36, fact37, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact0) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact23) (dec_false fact24) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact39, fact40⟩, realises10⟩
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact41, fact42, fact43, fact44, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact45, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact66, fact67, fact68, fact70, fact69, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact45) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact70) (dec_false fact69) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact75, fact76⟩, realises12⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact100, fact101, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact100) (dec_false fact101) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact113, fact114⟩, realises14⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared01.fact176, Shared01.fact192, Shared01.fact189, fact115, fact116, Shared01.fact210, Shared01.fact209, Shared01.fact211, Shared01.fact213, Shared01.fact195, Shared01.fact179, Shared01.fact193, fact117, fact91, Shared01.fact182, Shared01.fact173, Shared01.fact185, Shared01.fact203, Shared01.fact191, Shared01.fact183, fact118, fact119, fact120, fact121, Shared01.fact194, fact122, fact33, Shared01.fact178, Shared01.fact180, Shared01.fact177, Shared01.fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared01.fact176) (dec_true Shared01.fact192) (dec_true Shared01.fact189) (dec_false fact115) (dec_false fact116) (dec_false Shared01.fact210) (dec_false Shared01.fact209) (dec_false Shared01.fact211) (dec_false Shared01.fact213) (dec_false Shared01.fact195) (dec_false Shared01.fact179) (dec_false Shared01.fact193) (dec_false fact117) (dec_true fact91) (dec_false Shared01.fact182) (dec_false Shared01.fact173) (dec_false Shared01.fact185) (dec_true Shared01.fact203) (dec_false Shared01.fact191) (dec_false Shared01.fact183) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false Shared01.fact194) (dec_false fact122) (dec_false fact33) (dec_false Shared01.fact178) (dec_false Shared01.fact180) (dec_false Shared01.fact177) (dec_false Shared01.fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared01.fact169, Shared01.fact202⟩, realises15⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact123, fact124, fact125, fact126, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact127, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact150, fact149, fact151, fact152, fact153, fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact127) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact150) (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact155, fact156⟩, realises30⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact174, fact175, fact176, fact177, fact178, fact169, fact179, fact180, fact182, fact183, fact184, fact185, fact186, fact189, fact188, fact173, fact190, fact191, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true fact169) (dec_false fact179) (dec_false fact180) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact189) (dec_false fact188) (dec_false fact173) (dec_true fact190) (dec_true fact191) (dec_true fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact194, fact195⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared01.fact175, Shared01.fact174, Shared01.fact188, fact196, fact197, Shared00.fact283, Shared00.fact289, Shared00.fact290, Shared00.fact292, Shared00.fact286, Shared00.fact267, Shared00.fact284, Shared00.fact271, fact90, Shared01.fact181, Shared01.fact172, Shared01.fact184, Shared01.fact197, Shared01.fact190, Shared00.fact275, fact181, fact198, fact199, fact200, Shared00.fact285, fact201, Shared00.fact268, Shared00.fact266, Shared00.fact269, Shared00.fact265, Shared00.fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared01.fact175) (dec_true Shared01.fact174) (dec_true Shared01.fact188) (dec_false fact196) (dec_false fact197) (dec_false Shared00.fact283) (dec_false Shared00.fact289) (dec_false Shared00.fact290) (dec_false Shared00.fact292) (dec_false Shared00.fact286) (dec_false Shared00.fact267) (dec_false Shared00.fact284) (dec_false Shared00.fact271) (dec_true fact90) (dec_false Shared01.fact181) (dec_false Shared01.fact172) (dec_false Shared01.fact184) (dec_true Shared01.fact197) (dec_false Shared01.fact190) (dec_false Shared00.fact275) (dec_false fact181) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false Shared00.fact285) (dec_false fact201) (dec_false Shared00.fact268) (dec_false Shared00.fact266) (dec_true Shared00.fact269) (dec_true Shared00.fact265) (dec_true Shared00.fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared01.fact168, Shared01.fact199⟩, realises73⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact202, fact203, fact204, fact205, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact206, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact229, fact228, fact230, fact231, fact232, fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact206) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact229) (dec_false fact228) (dec_true fact230) (dec_true fact231) (dec_true fact232) (dec_true fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact234, fact235⟩, realises107⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact236, fact237, fact238, fact239, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact240, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact263, fact262, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact240) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact263) (dec_false fact262) (dec_true fact264) (dec_true fact265) (dec_true fact266) (dec_true fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact268, fact269⟩, realises112⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact270, fact271, fact272, fact273, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact274, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact297, fact296, fact298, fact299, fact300, fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact274) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact297) (dec_false fact296) (dec_true fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact302, fact303⟩, realises132⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact304, fact305, fact306, fact307, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact308, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact331, fact330, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact308) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_true fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact331) (dec_false fact330) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_true fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact336, fact337⟩, realises135⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact342, fact344, fact345, fact353, fact355, fact343, fact356, fact357, fact358, fact359, fact340, fact360, fact354, fact361, fact362, fact346, fact363, fact364, fact365, fact339, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false fact342) (dec_false fact344) (dec_false fact345) (dec_false fact353) (dec_false fact355) (dec_true fact343) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact340) (dec_false fact360) (dec_false fact354) (dec_false fact361) (dec_false fact362) (dec_true fact346) (dec_true fact363) (dec_true fact364) (dec_false fact365) (dec_true fact339) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact377, fact378⟩, realises139⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
