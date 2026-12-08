/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesKeller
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
private theorem fact0 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact158 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact1 : PreconnectedSpace (sp8) :=
  propLogic21 _ _ _ fact0 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact2 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact1 Shared01.fact108 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic179 _ _ _ Shared01.fact131 Shared01.fact129 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h11 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h11
  have h12 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h12
  have _h10 : Nonempty (sp8) := inferInstance
  have _h13 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic54 _ _ _ fact3 («conditional_rule.product-path-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5 : ¬(LocallyConnectedSpace (sp0)) :=
  have h17 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h17
  have h18 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h18
  have _h16 : Nonempty (sp8) := inferInstance
  have _h19 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic54 _ _ _ Shared01.fact112 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic64 _ _ Shared02.fact170 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact7 : ¬(DiscreteTopology (sp8)) :=
  have _h26 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ fact6 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact8 : ¬(Subsingleton (sp8)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp8)))
private theorem fact9 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic49 _ _ _ fact8 Shared01.fact129 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact10 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact11 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ Shared02.fact187 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h36 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h37 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact11 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h40 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h40
  have h41 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h41
  have _h39 : Nonempty (sp8) := inferInstance
  have _h42 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ _ _ fact12 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ Shared02.fact186 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact15 : ¬(TotallyDisconnectedSpace (sp8)) :=
  have _h48 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h49 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact14 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact16 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h52 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h52
  have h53 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h53
  have _h51 : Nonempty (sp8) := inferInstance
  have _h54 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ Shared02.fact188 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h60 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h61 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact19 : ¬(TotallySeparatedSpace (sp0)) :=
  have h64 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h64
  have h65 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h65
  have _h63 : Nonempty (sp8) := inferInstance
  have _h66 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ _ _ fact18 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ Shared02.fact190 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact21 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h72 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h73 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact20 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h76 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h76
  have h77 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h77
  have _h75 : Nonempty (sp8) := inferInstance
  have _h78 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ _ _ fact21 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic64 _ _ Shared02.fact170 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h84 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h85 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact23 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact25 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h88 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h88
  have h89 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h89
  have _h87 : Nonempty (sp8) := inferInstance
  have _h90 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ _ _ fact24 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : ¬(DiscreteTopology (sp0)) :=
  have _h93 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic50 _ _ fact7 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact27 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact11 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  have _h99 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h100 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact27 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact29 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h103 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h103
  have h104 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h104
  have _h102 : Nonempty (sp8) := inferInstance
  have _h105 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic51 _ _ _ fact28 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact154 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact31 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic21 _ _ _ fact30 Shared03.fact110 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact32 : BaireSpace (sp8) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp8)))
private theorem fact33 : T1Space (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact169 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact34 : T1Space (sp8) :=
  propLogic21 _ _ _ fact33 Shared03.fact127 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact35 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
private theorem fact36 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
private theorem fact37 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic9 _ _ _ fact36 fact6 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact38 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic59 _ _ _ fact37 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact39 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h125 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h125
  have h126 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h126
  have _h124 : Nonempty (sp8) := inferInstance
  have _h127 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic52 _ _ _ _ _ _ _ _ _ _ _ _ _ fact32 fact34 fact38 Shared01.fact127 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic14 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact41 : ¬(ContractibleSpace (sp0)) :=
  propLogic54 _ _ _ fact40 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic104 _ _ _ Shared03.fact124 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact43 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic51 _ _ _ fact42 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : ¬(CompactSpace (sp8)) :=
  have _h139 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h140 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ Shared03.fact113 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact45 : ¬(CompactSpace (sp0)) :=
  have h143 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h143
  have h144 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h144
  have _h142 : Nonempty (sp8) := inferInstance
  have _h145 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ _ _ fact44 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact46 : ¬(LocallyCompactSpace (sp8)) :=
  have _h149 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h150 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic104 _ _ _ Shared03.fact133 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact47 : ¬(LocallyCompactSpace (sp0)) :=
  have h153 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h153
  have h154 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h154
  have _h152 : Nonempty (sp8) := inferInstance
  have _h155 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic51 _ _ _ fact46 («conditional_rule.product-locally-compact-factors» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact48 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic62 _ _ Shared02.fact148 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact49 : SigmaCompactSpace (sp8) :=
  propLogic21 _ _ _ fact48 Shared03.fact130 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact50 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact49 Shared01.fact125 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact51 : T2Space (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact168 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact52 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact53 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact54 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic16 _ _ _ _ _ fact51 fact52 fact48 fact53 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact55 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic65 _ _ _ fact54 Shared03.fact136 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact56 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic55 _ _ _ fact55 Shared01.fact126 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact57 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic48 _ _ _ fact38 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact58 : T2Space (sp8) :=
  propLogic21 _ _ _ fact51 Shared03.fact126 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact59 : T2Space (sp0) :=
  propLogic1 _ _ _ fact58 Shared01.fact124 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic56 _ _ _ _ fact59 fact47 fact56 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact61 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact60 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact62 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact183 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact63 : SecondCountableTopology (sp8) :=
  propLogic21 _ _ _ fact62 Shared03.fact142 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact64 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact63 Shared01.fact109 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact65 : TopologyByExample.KCSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ Shared01.fact124 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact66 : TopologyByExample.WellFilteredSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact67 : BaireSpace (sp0) :=
  have h196 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h196
  have h197 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h197
  have _h195 : Nonempty (sp8) := inferInstance
  have _h198 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic229 _ _ _ _ _ _ _ fact32 Shared01.fact111 fact66 («conditional_rule.product-baire-transfers» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact68 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic128 _ _ _ _ _ _ fact50 fact64 fact59 fact67 fact47 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact69 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact61 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact70 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact71 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h205 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h206 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact70 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact72 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h209 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h209
  have h210 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h210
  have _h208 : Nonempty (sp8) := inferInstance
  have _h211 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic51 _ _ _ fact71 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact73 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h215 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h215
  have h216 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h216
  have _h214 : Nonempty (sp8) := inferInstance
  have _h217 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic212 _ _ _ _ _ Shared01.fact98 Shared01.fact123 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact74 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h221 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h222 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic98 _ _ _ fact11 Shared03.fact137 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact75 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h225 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h225
  have h226 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h226
  have _h224 : Nonempty (sp8) := inferInstance
  have _h227 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic51 _ _ _ fact74 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact76 : RegularSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact151 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact77 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact150 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact78 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact79 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact80 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact81 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic26 _ _ _ _ fact62 fact79 fact80 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact82 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic27 _ _ _ _ fact62 fact76 fact81 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact83 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact82 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact84 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  have _h245 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h246 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact83 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact85 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h249 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h249
  have h250 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h250
  have _h248 : Nonempty (sp8) := inferInstance
  have _h251 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic51 _ _ _ fact84 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact86 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  have _h255 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h256 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact82 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact87 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h259 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h259
  have h260 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h260
  have _h258 : Nonempty (sp8) := inferInstance
  have _h261 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic51 _ _ _ fact86 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact88 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  have _h265 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h266 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact81 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact89 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h269 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h269
  have h270 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h270
  have _h268 : Nonempty (sp8) := inferInstance
  have _h271 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic51 _ _ _ fact88 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact90 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  have _h275 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h276 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact80 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact91 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h279 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h279
  have h280 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h280
  have _h278 : Nonempty (sp8) := inferInstance
  have _h281 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic51 _ _ _ fact90 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact92 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact31 Shared01.fact105 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact93 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact184 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact94 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic21 _ _ _ fact93 Shared03.fact141 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact95 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact94 Shared01.fact110 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact96 : ¬(PreconnectedSpace (sp9)) :=
  have _h292 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h293 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact97 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h296 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h297 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact98 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic194 _ _ _ Shared02.fact175 Shared02.fact158 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact99 : LocallyConnectedSpace (sp9) :=
  propLogic63 _ _ _ fact98 Shared03.fact135 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact100 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic14 _ _ fact96 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact101 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
private theorem fact102 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic59 _ _ _ fact101 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact103 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact102 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact104 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic59 _ _ _ fact11 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact105 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic59 _ _ _ fact14 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact106 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic59 _ _ _ fact17 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact107 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic59 _ _ _ fact20 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact108 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic59 _ _ _ fact23 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact109 : ¬(DiscreteTopology (sp9)) :=
  propLogic59 _ _ _ fact6 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact110 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic59 _ _ _ fact27 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact111 : ¬(ContractibleSpace (sp9)) :=
  propLogic14 _ _ fact97 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact112 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact96 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact113 : ¬(CompactSpace (sp9)) :=
  propLogic60 _ _ _ Shared03.fact113 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact114 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic60 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact115 : SigmaCompactSpace (sp9) :=
  propLogic63 _ _ _ fact48 Shared03.fact130 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact116 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic59 _ _ _ fact54 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact117 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic65 _ _ _ fact37 Shared03.fact129 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact118 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic62 _ _ Shared02.fact148 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
private theorem fact119 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ _ fact76 fact118 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h342 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h343 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic230 _ _ _ _ _ fact119 Shared03.fact133 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic14 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact122 : SecondCountableTopology (sp9) :=
  propLogic63 _ _ _ fact62 Shared03.fact142 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact123 : T2Space (sp9) :=
  propLogic63 _ _ _ fact51 Shared03.fact126 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact124 : BaireSpace (sp9) :=
  propLogic63 _ _ _ fact52 Shared03.fact111 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact125 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic128 _ _ _ _ _ _ fact115 fact122 fact123 fact124 fact114 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp9)))
private theorem fact126 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic14 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact127 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic68 _ _ _ fact70 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
private theorem fact129 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic59 _ _ _ fact128 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h362 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h359 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact122 fact129 h362
  exact h359
private theorem fact131 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic59 _ _ _ fact83 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact132 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic59 _ _ _ fact82 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact133 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic59 _ _ _ fact81 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact134 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic59 _ _ _ fact80 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact135 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic63 _ _ _ fact30 Shared03.fact110 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact136 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic63 _ _ _ fact93 Shared03.fact141 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact137 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ _ fact1 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact138 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact178 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
private theorem fact139 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic21 _ _ _ fact138 Shared03.fact117 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact140 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic1 _ _ _ fact139 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact141 : ¬(LocallyConnectedSpace (sp2)) :=
  have h385 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h385
  have h386 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h386
  have _h384 : Nonempty (sp8) := inferInstance
  have _h387 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact24 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact142 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic49 _ _ _ fact8 Shared01.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact143 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have h395 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h395
  have h396 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h396
  have _h394 : Nonempty (sp8) := inferInstance
  have _h397 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact41 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact145 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have h401 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h401
  have h402 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h402
  have _h400 : Nonempty (sp8) := inferInstance
  have _h403 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact36 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact146 : ¬(TotallySeparatedSpace (sp2)) :=
  have h407 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h407
  have h408 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h408
  have _h406 : Nonempty (sp8) := inferInstance
  have _h409 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact42 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact147 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h413 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h413
  have h414 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h414
  have _h412 : Nonempty (sp8) := inferInstance
  have _h415 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact45 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact148 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have h419 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h419
  have h420 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h420
  have _h418 : Nonempty (sp8) := inferInstance
  have _h421 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact39 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact149 : ¬(DiscreteTopology (sp2)) :=
  have _h424 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic50 _ _ fact7 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact150 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have h428 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h428
  have h429 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h429
  have _h427 : Nonempty (sp8) := inferInstance
  have _h430 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic53 _ _ _ Shared01.fact37 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact151 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have h434 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h434
  have h435 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h435
  have _h433 : Nonempty (sp8) := inferInstance
  have _h436 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ _ _ _ _ _ _ _ _ _ _ fact32 fact34 fact38 Shared01.fact36 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact152 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact153 : ContractibleSpace (sp8) :=
  propLogic63 _ _ _ fact53 fact152 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact154 : ContractibleSpace (sp2) :=
  propLogic72 _ _ _ fact153 Shared01.fact12 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact155 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic51 _ _ _ fact42 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact156 : ¬(CompactSpace (sp2)) :=
  have h446 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h446
  have h447 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h447
  have _h445 : Nonempty (sp8) := inferInstance
  have _h448 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ fact44 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact157 : ¬(LocallyCompactSpace (sp2)) :=
  have h452 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h452
  have h453 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h453
  have _h451 : Nonempty (sp8) := inferInstance
  have _h454 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact46 («conditional_rule.product-locally-compact-factors» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact158 : SigmaCompactSpace (sp2) :=
  propLogic1 _ _ _ fact49 Shared01.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact159 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic55 _ _ _ fact55 Shared01.fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact160 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic54 _ _ _ Shared01.fact28 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact161 : T2Space (sp2) :=
  propLogic1 _ _ _ fact58 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact162 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic56 _ _ _ _ fact161 fact157 fact159 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h3 := h3))
private theorem fact163 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact162 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact164 : SecondCountableTopology (sp2) :=
  propLogic1 _ _ _ fact63 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact165 : BaireSpace (sp2) :=
  have h473 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h473
  have h474 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h474
  have _h472 : Nonempty (sp8) := inferInstance
  have _h475 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic229 _ _ _ _ _ _ _ fact32 Shared01.fact33 Shared01.fact44 («conditional_rule.product-baire-transfers» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact166 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic128 _ _ _ _ _ _ fact158 fact164 fact161 fact165 fact157 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact167 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact163 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact168 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have h482 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h482
  have h483 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h483
  have _h481 : Nonempty (sp8) := inferInstance
  have _h484 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic53 _ _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact169 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have h488 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h488
  have h489 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h489
  have _h487 : Nonempty (sp8) := inferInstance
  have _h490 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic212 _ _ _ _ _ Shared01.fact1 Shared01.fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact170 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have h494 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h494
  have h495 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h495
  have _h493 : Nonempty (sp8) := inferInstance
  have _h496 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic49 _ _ _ fact12 Shared01.fact41 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact171 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have h500 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h500
  have h501 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h501
  have _h499 : Nonempty (sp8) := inferInstance
  have _h502 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact84 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact172 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have h506 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h506
  have h507 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h507
  have _h505 : Nonempty (sp8) := inferInstance
  have _h508 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact86 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact173 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have h512 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h512
  have h513 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h513
  have _h511 : Nonempty (sp8) := inferInstance
  have _h514 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact88 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact174 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have h518 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h518
  have h519 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h519
  have _h517 : Nonempty (sp8) := inferInstance
  have _h520 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact90 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact175 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic1 _ _ _ fact31 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact176 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic1 _ _ _ fact94 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact177 : LocallyConnectedSpace (sp8) :=
  propLogic21 _ _ _ fact98 Shared03.fact135 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact179 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic98 _ _ _ fact178 Shared03.fact128 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact179 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact181 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  have _h535 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h536 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic103 _ _ _ _ _ _ _ _ _ _ _ _ _ fact52 fact33 fact37 Shared03.fact143 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic56 _ _ _ _ fact58 fact46 fact55 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp8)) (h3 := h3))
private theorem fact183 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic14 _ _ fact182 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact184 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic25 _ _ _ _ _ fact1 fact63 fact32 fact182 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact185 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic14 _ _ fact183 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact186 : CompactSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact148 («conditional_rule.countable-power-compact» (X := (unitInterval)))
private theorem fact187 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
private theorem fact188 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h549 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h550 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic115 _ _ _ _ _ fact186 fact187 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact189 : ¬(PreconnectedSpace (sp5)) :=
  have h554 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h554
  have _h553 : Nonempty (sp9) := inferInstance
  have h556 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h556
  have _h555 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h556
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h560 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h560
  have _h559 : Nonempty (sp9) := inferInstance
  have h562 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h562
  have _h561 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h562
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact191 : LocallyConnectedSpace (sp5) :=
  propLogic72 _ _ _ fact99 Shared03.fact62 («conditional_rule.sum-locally-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact189 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact193 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic48 _ _ _ fact102 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp9)) (Y := (Bool)))
private theorem fact194 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact193 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact195 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic48 _ _ _ fact104 («conditional_rule.sum-totally-path-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact196 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic48 _ _ _ fact105 («conditional_rule.sum-totally-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact197 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic48 _ _ _ fact106 («conditional_rule.sum-totally-separated» (X := (sp9)) (Y := (Bool)))
private theorem fact198 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic48 _ _ _ fact107 («conditional_rule.sum-zero-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic48 _ _ _ fact108 («conditional_rule.sum-scattered» (X := (sp9)) (Y := (Bool)))
private theorem fact200 : ¬(DiscreteTopology (sp5)) :=
  propLogic48 _ _ _ fact109 («conditional_rule.sum-discrete» (X := (sp9)) (Y := (Bool)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic48 _ _ _ fact110 («conditional_rule.sum-punctiform» (X := (sp9)) (Y := (Bool)))
private theorem fact202 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact190 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact189 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact204 : ¬(CompactSpace (sp5)) :=
  propLogic48 _ _ _ fact113 («conditional_rule.sum-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact205 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic48 _ _ _ fact114 («conditional_rule.sum-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact206 : SigmaCompactSpace (sp5) :=
  propLogic72 _ _ _ fact115 Shared03.fact70 («conditional_rule.sum-sigma-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic54 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact208 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic80 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h602 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h602
  have _h601 : Nonempty (sp9) := inferInstance
  have h604 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h604
  have _h603 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h604
    exact (inferInstance))
  propLogic129 _ _ _ _ _ fact105 Shared03.fact64 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp9)) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact209 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact211 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic137 _ _ _ _ _ _ _ _ _ _ fact136 Shared03.fact69 fact117 Shared03.fact37 fact125 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp9)) (Y := (Bool)))
private theorem fact212 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact210 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact213 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact214 : SecondCountableTopology (sp5) :=
  propLogic72 _ _ _ fact122 Shared03.fact68 («conditional_rule.sum-second-countable» (X := (sp9)) (Y := (Bool)))
private theorem fact215 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic48 _ _ _ fact129 («conditional_rule.sum-embeddable-in-real-line» (X := (sp9)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h619 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h614 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact214 fact215 h619
  exact h614
private theorem fact217 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic48 _ _ _ fact131 («conditional_rule.sum-dim-at-most-one» (X := (sp9)) (Y := (Bool)))
private theorem fact218 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic48 _ _ _ fact132 («conditional_rule.sum-finite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact219 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic48 _ _ _ fact133 («conditional_rule.sum-countable-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact220 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic48 _ _ _ fact134 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact221 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic72 _ _ _ fact135 Shared03.fact38 («conditional_rule.sum-completely-metrizable» (X := (sp9)) (Y := (Bool)))
private theorem fact222 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic72 _ _ _ fact136 Shared03.fact69 («conditional_rule.sum-separable» (X := (sp9)) (Y := (Bool)))
private theorem fact223 : ¬(PreconnectedSpace (sp10)) :=
  have h634 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h634
  have _h633 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h634
    exact (inferInstance))
  have _h635 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ Shared02.fact44 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact224 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have h639 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h639
  have _h638 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h639
    exact (inferInstance))
  have _h640 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ Shared02.fact45 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact225 : LocallyConnectedSpace (sp10) :=
  propLogic21 _ _ _ Shared02.fact62 Shared03.fact135 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact226 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic98 _ _ _ Shared02.fact43 Shared03.fact128 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact227 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp10)))
private theorem fact228 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have h650 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h650
  have _h649 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h650
    exact (inferInstance))
  have _h651 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ Shared03.fact137 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact229 : ¬(TotallyDisconnectedSpace (sp10)) :=
  have h655 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h655
  have _h654 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h655
    exact (inferInstance))
  have _h656 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ Shared03.fact143 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact230 : ¬(TotallySeparatedSpace (sp10)) :=
  have h660 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h660
  have _h659 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h660
    exact (inferInstance))
  have _h661 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ Shared03.fact144 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h665 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h665
  have _h664 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h665
    exact (inferInstance))
  have _h666 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ Shared03.fact146 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact232 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  have h670 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h670
  have _h669 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h670
    exact (inferInstance))
  have _h671 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact233 : ¬(DiscreteTopology (sp10)) :=
  have h675 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h675
  have _h674 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h675
    exact (inferInstance))
  propLogic50 _ _ Shared03.fact121 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact234 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  have h679 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h679
  have _h678 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h679
    exact (inferInstance))
  have _h680 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic104 _ _ _ Shared03.fact138 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact235 : SigmaCompactSpace (sp10) :=
  propLogic21 _ _ _ Shared02.fact73 Shared03.fact130 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact236 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ Shared03.fact114 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact237 : RegularSpace (sp10) :=
  propLogic21 _ _ _ Shared02.fact70 fact236 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact238 : T1Space (sp10) :=
  propLogic21 _ _ _ Shared02.fact75 Shared03.fact127 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact239 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  have h693 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h693
  have _h692 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h693
    exact (inferInstance))
  have _h694 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic104 _ _ _ Shared03.fact120 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact240 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic32 _ _ _ _ _ fact235 fact237 fact238 fact239 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp10)))
private theorem fact241 : ¬(ContractibleSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact46 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact242 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic68 _ _ _ Shared02.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact243 : ¬(CompactSpace (sp10)) :=
  have h703 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h703
  have _h702 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h703
    exact (inferInstance))
  have _h704 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ Shared02.fact38 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact244 : ¬(LocallyCompactSpace (sp10)) :=
  have h708 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h708
  have _h707 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h708
    exact (inferInstance))
  have _h709 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic104 _ _ _ Shared03.fact133 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact245 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic65 _ _ _ Shared02.fact64 Shared03.fact136 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact246 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic60 _ _ _ Shared03.fact129 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact247 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact248 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have h717 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h717
  have _h716 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h717
    exact (inferInstance))
  have _h718 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic135 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact68 Shared03.fact118 fact247 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact249 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic14 _ _ fact248 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact250 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have h724 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h724
  have _h723 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h724
    exact (inferInstance))
  have _h725 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic130 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact68 Shared02.fact47 Shared03.fact118 Shared03.fact142 fact247 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact251 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic14 _ _ fact249 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact252 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  have h731 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h731
  have _h730 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h731
    exact (inferInstance))
  have _h732 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ Shared02.fact71 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact253 : SecondCountableTopology (sp10) :=
  propLogic21 _ _ _ Shared02.fact72 Shared03.fact142 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact254 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  have h739 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h739
  have _h738 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h739
    exact (inferInstance))
  have _h740 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic104 _ _ _ Shared03.fact122 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h742 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h734 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact253 fact254 h742
  exact h734
private theorem fact256 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic146 _ _ _ _ _ _ _ _ Shared02.fact36 Shared03.fact123 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact257 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic21 _ _ _ Shared02.fact51 Shared03.fact119 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact258 : CompletelyNormalSpace (sp10) :=
  have h750 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h750
  have _h749 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h750
    exact (inferInstance))
  propLogic70 _ _ _ Shared02.fact36 Shared03.fact116 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact259 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic12 _ _ _ _ fact253 fact258 fact257 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp10)))
private theorem fact260 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic21 _ _ _ Shared02.fact39 Shared03.fact110 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact261 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic21 _ _ _ Shared02.fact47 Shared03.fact141 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact262 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic37 _ _ _ Shared03.fact132 Shared03.fact121 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact263 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ Shared03.fact125 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact264 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ fact247 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact265 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
private theorem fact266 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ fact264 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h766 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * - 
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h765 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic231 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared03.fact118 Shared03.fact141 Shared03.fact122 h766
  exact h765
private theorem fact268 : ¬(PreconnectedSpace (sp1)) :=
  have h769 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h769
  have h770 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h770
  have _h768 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h771 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h775 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h775
  have h776 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h776
  have _h774 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h777 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact46 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact271 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h783 : Nonempty (ℕ → Bool) := inferInstance
  have _h784 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic59 _ _ _ fact270 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact272 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic48 _ _ _ fact271 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact273 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact268 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact274 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic54 _ _ _ Shared01.fact120 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact275 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact274 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact276 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact74 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact277 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact276 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact278 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic72 _ _ _ fact277 Shared01.fact131 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact279 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic54 _ _ _ Shared01.fact127 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact280 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic54 _ _ _ Shared01.fact134 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic54 _ _ _ Shared01.fact136 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact282 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h809 : Nonempty (ℕ → Bool) := inferInstance
  have _h810 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic59 _ _ _ fact282 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact284 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic48 _ _ _ fact283 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact285 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact286 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h817 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic50 _ _ fact285 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact287 : ¬(DiscreteTopology (sp1)) :=
  propLogic48 _ _ _ fact286 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic54 _ _ _ Shared01.fact128 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact269 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact290 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact268 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact291 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h828 : Nonempty (ℕ → Bool) := inferInstance
  have _h829 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic60 _ _ _ Shared03.fact82 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact292 : ¬(CompactSpace (sp1)) :=
  propLogic48 _ _ _ fact291 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact293 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h834 : Nonempty (ℕ → Bool) := inferInstance
  have _h835 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic104 _ _ _ Shared03.fact78 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact294 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact296 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact295 Shared03.fact103 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact297 : SigmaCompactSpace (sp1) :=
  propLogic72 _ _ _ fact296 Shared01.fact125 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact298 : T2Space (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact299 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact38 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact300 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact301 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact302 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact298 fact300 fact295 fact301 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact303 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic65 _ _ _ fact302 Shared03.fact98 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact304 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ fact303 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact305 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact306 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact305 fact285 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact307 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic59 _ _ _ fact306 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact308 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic55 _ _ _ fact307 Shared01.fact122 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact64 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact310 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact309 Shared03.fact107 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact311 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h870 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h870
  have h871 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h871
  have _h869 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h872 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic189 _ _ _ _ _ _ _ _ _ _ _ fact310 Shared01.fact108 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact311 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact313 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact314 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact313 Shared03.fact102 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact315 : SecondCountableTopology (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact316 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact315 Shared03.fact101 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact298 Shared03.fact105 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact318 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact299 Shared03.fact85 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact319 : BaireSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact320 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic128 _ _ _ _ _ _ fact296 fact316 fact317 fact319 fact293 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact321 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have h894 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h894
  have h895 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h895
  have _h893 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h896 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic190 _ _ _ _ _ _ _ _ _ _ _ fact314 Shared01.fact110 fact310 Shared01.fact108 fact320 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact312 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact323 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact75 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact324 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic79 _ _ _ _ _ fact323 fact299 fact315 fact285 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact325 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h906 : Nonempty (ℕ → Bool) := inferInstance
  have _h907 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic68 _ _ _ fact324 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic51 _ _ _ fact325 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact327 : SecondCountableTopology (sp1) :=
  propLogic72 _ _ _ fact316 Shared01.fact109 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact328 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic54 _ _ _ Shared01.fact118 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h915 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h910 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact327 fact328 h915
  exact h910
private theorem fact330 : CompactSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact41 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact331 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic69 _ _ _ _ _ fact330 Shared03.fact90 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact332 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact323 Shared03.fact88 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic1 _ _ _ fact331 fact332 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact334 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic72 _ _ _ fact333 Shared01.fact114 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact335 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact336 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic72 _ _ _ fact335 Shared01.fact115 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact337 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact338 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact339 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact338 Shared03.fact89 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact340 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic72 _ _ _ fact339 Shared01.fact116 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact341 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact42 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact342 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic21 _ _ _ fact341 Shared03.fact84 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact344 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact345 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic12 _ _ _ _ fact316 fact344 fact339 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact346 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic72 _ _ _ fact345 Shared01.fact135 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact347 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic72 _ _ _ fact318 Shared01.fact105 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact348 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic72 _ _ _ fact314 Shared01.fact110 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact349 : ¬(PreconnectedSpace (sp6)) :=
  have h954 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h954
  have h956 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h956
  have h955 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h956
    exact (inferInstance))
  let : Nonempty ℕ := h955
  have _h953 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h957 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact350 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h961 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h961
  have h963 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h963
  have h962 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h963
    exact (inferInstance))
  let : Nonempty ℕ := h962
  have _h960 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h964 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact351 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h968 : Nonempty (ℕ → Bool) := inferInstance
  have h970 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h970
  have _h969 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h970
    exact (inferInstance))
  propLogic59 _ _ _ fact270 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact352 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic48 _ _ _ fact351 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact353 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic14 _ _ fact349 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact354 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic54 _ _ _ Shared01.fact120 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact355 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact354 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact356 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact276 Shared02.fact76 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact357 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic72 _ _ _ fact356 Shared01.fact131 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact358 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic54 _ _ _ Shared01.fact127 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact359 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic54 _ _ _ Shared01.fact134 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic54 _ _ _ Shared01.fact136 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact361 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h991 : Nonempty (ℕ → Bool) := inferInstance
  have h993 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h993
  have _h992 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h993
    exact (inferInstance))
  propLogic59 _ _ _ fact282 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact362 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic48 _ _ _ fact361 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact363 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have h999 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h999
  have _h998 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h999
    exact (inferInstance))
  propLogic50 _ _ fact285 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact364 : ¬(DiscreteTopology (sp6)) :=
  propLogic48 _ _ _ fact363 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact365 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic54 _ _ _ Shared01.fact128 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact366 : ¬(ContractibleSpace (sp6)) :=
  propLogic14 _ _ fact350 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact367 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact349 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact368 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1010 : Nonempty (ℕ → Bool) := inferInstance
  have h1012 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1012
  have _h1011 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1012
    exact (inferInstance))
  propLogic60 _ _ _ Shared02.fact38 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact369 : ¬(CompactSpace (sp6)) :=
  propLogic48 _ _ _ fact368 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact370 : RegularSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact371 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact372 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact370 fact371 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact373 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact372 Shared02.fact63 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact374 : LocallyCompactSpace (sp6) :=
  propLogic72 _ _ _ fact373 Shared01.fact111 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact375 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact295 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact376 : SigmaCompactSpace (sp6) :=
  propLogic72 _ _ _ fact375 Shared01.fact125 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact377 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic65 _ _ _ fact302 Shared02.fact64 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact378 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic48 _ _ _ fact377 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact379 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic59 _ _ _ fact306 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact380 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic55 _ _ _ fact379 Shared01.fact122 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact381 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact309 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact382 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h1041 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1041
  have h1043 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1043
  have h1042 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1043
    exact (inferInstance))
  let : Nonempty ℕ := h1042
  have _h1040 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h1044 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic189 _ _ _ _ _ _ _ _ _ _ _ fact381 Shared01.fact108 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact383 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact382 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact384 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact313 Shared02.fact47 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact385 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h1052 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1052
  have h1054 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1054
  have h1053 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1054
    exact (inferInstance))
  let : Nonempty ℕ := h1053
  have _h1051 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h1055 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ fact384 Shared01.fact110 fact381 Shared01.fact108 Shared01.fact113 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact386 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact383 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact387 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1061 : Nonempty (ℕ → Bool) := inferInstance
  have h1063 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1063
  have _h1062 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1063
    exact (inferInstance))
  propLogic68 _ _ _ fact324 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact388 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic51 _ _ _ fact387 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact389 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact315 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact390 : SecondCountableTopology (sp6) :=
  propLogic72 _ _ _ fact389 Shared01.fact109 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact391 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic54 _ _ _ Shared01.fact118 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h1073 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h1066 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact390 fact391 h1073
  exact h1066
private theorem fact393 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic69 _ _ _ _ _ fact330 Shared02.fact61 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact394 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact323 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact395 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact393 fact394 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact396 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic72 _ _ _ fact395 Shared01.fact114 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact397 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact398 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic72 _ _ _ fact397 Shared01.fact115 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact399 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact338 Shared02.fact51 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact400 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic72 _ _ _ fact399 Shared01.fact116 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact401 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h1094 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h1093 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact401 h1094
    exact h1093
private theorem fact403 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have h1096 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1096
  have _h1095 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1096
    exact (inferInstance))
  propLogic70 _ _ _ Shared02.fact36 fact402 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact404 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic12 _ _ _ _ fact389 fact403 fact399 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact405 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic72 _ _ _ fact404 Shared01.fact135 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact406 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact299 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact407 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic72 _ _ _ fact406 Shared01.fact105 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact408 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic72 _ _ _ fact384 Shared01.fact110 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact409 : ¬(PreconnectedSpace (sp3)) :=
  have _h1107 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h1108 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact410 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h1111 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h1112 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact411 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact97 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact412 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact409 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact413 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic54 _ _ _ Shared01.fact120 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact414 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact413 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact415 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact108 Shared01.fact131 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact416 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic54 _ _ _ Shared01.fact127 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact417 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic54 _ _ _ Shared01.fact134 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact418 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic54 _ _ _ Shared01.fact136 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact419 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic54 _ _ _ Shared01.fact133 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact420 : ¬(DiscreteTopology (sp3)) :=
  propLogic48 _ _ _ Shared03.fact92 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact421 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic54 _ _ _ Shared01.fact128 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact422 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact410 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact423 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact409 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact424 : ¬(CompactSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact425 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact78 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact426 : SigmaCompactSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact103 Shared01.fact125 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact427 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact98 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact428 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic126 _ _ _ Shared03.fact96 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact429 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h1151 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h1152 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic189 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact107 Shared01.fact108 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact430 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact429 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact431 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic166 _ _ _ _ _ _ _ Shared03.fact101 Shared01.fact109 Shared03.fact83 Shared03.fact92 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact432 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact430 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact433 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic51 _ _ _ Shared03.fact100 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact434 : SecondCountableTopology (sp3) :=
  propLogic72 _ _ _ Shared03.fact101 Shared01.fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact435 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic54 _ _ _ Shared01.fact118 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h1167 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h1162 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact434 fact435 h1167
  exact h1162
private theorem fact437 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact91 Shared01.fact114 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact438 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact93 Shared01.fact115 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact439 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact89 Shared01.fact116 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact440 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact109 Shared01.fact135 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact441 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact85 Shared01.fact105 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact442 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic72 _ _ _ Shared03.fact102 Shared01.fact110 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact443 : ¬(PreconnectedSpace (sp4)) :=
  have h1183 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1183
  have h1182 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1183
    exact (inferInstance))
  let : Nonempty ℕ := h1182
  have _h1181 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h1184 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact444 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h1189 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1189
  have h1188 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1189
    exact (inferInstance))
  let : Nonempty ℕ := h1188
  have _h1187 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h1190 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact445 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic54 _ _ _ Shared01.fact112 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact446 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact443 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact447 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic54 _ _ _ Shared01.fact120 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact448 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact447 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact449 : Countable (OnePoint (ℕ)) :=
  propLogic123 _ _ Shared02.fact40 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact450 : T1Space (OnePoint (ℕ)) :=
  propLogic123 _ _ Shared02.fact75 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact451 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic22 _ _ _ fact449 fact450 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
private theorem fact452 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact451 Shared02.fact76 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact453 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic72 _ _ _ fact452 Shared01.fact131 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact454 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic54 _ _ _ Shared01.fact127 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact455 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic54 _ _ _ Shared01.fact134 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact456 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic54 _ _ _ Shared01.fact136 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact457 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic54 _ _ _ Shared01.fact133 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact458 : ¬(DiscreteTopology (sp4)) :=
  propLogic54 _ _ _ Shared01.fact117 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact459 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic54 _ _ _ Shared01.fact128 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact460 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact444 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact461 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact443 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact462 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact463 : ¬(CompactSpace (sp4)) :=
  propLogic48 _ _ _ fact462 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact464 : RegularSpace (OnePoint (ℕ)) :=
  propLogic170 _ _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact465 : CompactSpace (OnePoint (ℕ)) :=
  propLogic154 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact466 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact465 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact467 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact464 fact466 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact468 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact467 Shared02.fact63 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact469 : LocallyCompactSpace (sp4) :=
  propLogic72 _ _ _ fact468 Shared01.fact111 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact470 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact465 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
private theorem fact471 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact470 Shared02.fact73 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact472 : SigmaCompactSpace (sp4) :=
  propLogic72 _ _ _ fact471 Shared01.fact125 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact473 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic54 _ _ _ Shared01.fact126 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact474 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic80 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact475 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic126 _ _ _ fact474 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact476 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic123 _ _ Shared02.fact56 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact477 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic22 _ _ _ fact476 fact450 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact478 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact477 Shared02.fact68 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact479 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h1263 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1263
  have h1262 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1263
    exact (inferInstance))
  let : Nonempty ℕ := h1262
  have _h1261 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h1264 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic189 _ _ _ _ _ _ _ _ _ _ _ fact478 Shared01.fact108 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact480 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact479 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1273 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h1272 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic148 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared02.fact40 Shared02.fact36 h1273
    exact h1272
private theorem fact482 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic123 _ _ Shared02.fact48 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1276 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h1271 : FirstCountableTopology (OnePoint (ℕ)) := propLogic41 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact481 fact482 h1276
    exact h1271
private theorem fact484 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic22 _ _ _ fact449 fact483 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact485 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact484 Shared02.fact72 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact486 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact476 Shared02.fact56 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact487 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic100 _ _ Shared02.fact38 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact488 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact487 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact489 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic166 _ _ _ _ _ _ _ fact485 Shared01.fact109 fact486 fact488 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact490 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact480 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact491 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic53 _ _ _ Shared01.fact130 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact492 : SecondCountableTopology (sp4) :=
  propLogic72 _ _ _ fact485 Shared01.fact109 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact493 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic54 _ _ _ Shared01.fact118 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h1295 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h1290 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact492 fact493 h1295
  exact h1290
private theorem fact495 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic151 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact52 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
private theorem fact496 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact495 Shared02.fact52 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact497 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic72 _ _ _ fact496 Shared01.fact114 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact498 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic151 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact53 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
private theorem fact499 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact498 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact500 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic72 _ _ _ fact499 Shared01.fact115 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact501 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic152 _ _ Shared02.fact51 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
private theorem fact502 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact501 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact503 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic72 _ _ _ fact502 Shared01.fact116 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact504 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic153 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact77 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
private theorem fact505 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact504 Shared02.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact506 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic72 _ _ _ fact505 Shared01.fact135 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact507 : T2Space (OnePoint (ℕ)) :=
  propLogic155 _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact508 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic156 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact59 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact509 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic157 _ _ _ _ _ fact465 fact507 fact508 fact476 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact510 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic31 _ _ _ fact509 fact482 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact511 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact510 fact466 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact512 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact511 Shared02.fact39 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact513 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic72 _ _ _ fact512 Shared01.fact105 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact514 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic123 _ _ Shared02.fact47 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact515 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact514 Shared02.fact47 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact516 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic72 _ _ _ fact515 Shared01.fact110 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact517 : T1Space (sp7) :=
  propLogic72 _ _ _ fact450 Shared01.fact132 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact518 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic177 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact519 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic178 _ _ _ fact476 fact518 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact520 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic126 _ _ _ fact519 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact521 : ¬(DiscreteTopology (sp7)) :=
  propLogic48 _ _ _ fact487 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact522 : ¬(Subsingleton (sp7)) :=
  propLogic7 _ _ fact521 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp7)))
private theorem fact523 : ¬(PreconnectedSpace (sp7)) :=
  propLogic193 _ _ _ _ fact517 fact520 fact522 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp7)))
private theorem fact524 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic72 _ _ _ fact451 Shared01.fact131 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact525 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  propLogic179 _ _ _ fact524 fact522 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp7)))
private theorem fact526 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic47 _ _ _ fact477 fact487 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact527 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic48 _ _ _ fact526 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact528 : CompactSpace (sp7) :=
  propLogic72 _ _ _ fact465 Shared01.fact98 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact529 : NormalSpace (OnePoint (ℕ)) :=
  propLogic170 _ _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem fact530 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ _ Shared01.fact98 Shared01.fact124 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact531 : NormalSpace (sp7) :=
  propLogic72 _ _ _ fact529 fact530 («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact532 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic170 _ _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact533 : T0Space (OnePoint (ℕ)) :=
  propLogic123 _ _ Shared02.fact66 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact534 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ _ fact532 fact533 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (ℕ))))
private theorem fact535 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic7 _ _ fact487 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact536 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ _ fact534 fact535 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact537 : ¬(TopologyByExample.StronglyConnectedSpace (sp7)) :=
  propLogic51 _ _ _ fact536 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact538 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic176 _ _ _ _ fact528 fact531 fact537 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp7)))
private theorem fact539 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic54 _ _ _ Shared01.fact120 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact540 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact539 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact541 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic54 _ _ _ Shared01.fact127 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact542 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic54 _ _ _ Shared01.fact134 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic54 _ _ _ Shared01.fact136 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact544 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic54 _ _ _ Shared01.fact133 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact545 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic54 _ _ _ Shared01.fact128 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact546 : ¬(ContractibleSpace (sp7)) :=
  propLogic14 _ _ fact525 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact547 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact523 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact548 : LocallyCompactSpace (sp7) :=
  propLogic72 _ _ _ fact467 Shared01.fact111 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact549 : SigmaCompactSpace (sp7) :=
  propLogic72 _ _ _ fact470 Shared01.fact125 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact550 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic48 _ _ _ fact518 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact551 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ _ fact519 Shared01.fact117 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact552 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact551 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact553 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic166 _ _ _ _ _ _ _ fact484 Shared01.fact109 fact476 fact487 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact554 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact552 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact555 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic172 _ _ _ _ fact476 fact450 fact487 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact556 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic51 _ _ _ fact555 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact557 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic83 _ _ _ _ _ fact465 Shared01.fact98 Shared01.fact123 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact558 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic54 _ _ _ Shared01.fact118 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact559 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic72 _ _ _ fact495 Shared01.fact114 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact560 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic72 _ _ _ fact498 Shared01.fact115 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact561 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic72 _ _ _ fact501 Shared01.fact116 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact562 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic72 _ _ _ fact504 Shared01.fact135 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact563 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic72 _ _ _ fact511 Shared01.fact105 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact564 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic72 _ _ _ fact514 Shared01.fact110 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact2, fact4, fact5, fact9, fact10, fact13, fact16, fact19, fact22, fact25, fact26, fact29, fact39, fact41, fact43, fact45, fact47, fact50, fact56, fact57, fact60, fact61, fact68, fact69, fact72, fact73, fact75, fact85, fact87, fact89, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact2) (dec_false fact4) (dec_false fact5) (dec_false fact9) (dec_false fact10) (dec_false fact13) (dec_false fact16) (dec_false fact19) (dec_false fact22) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_true fact50) (dec_false fact56) (dec_false fact57) (dec_false fact60) (dec_false fact61) (dec_false fact68) (dec_false fact69) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact92, fact95⟩, realises10⟩
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact96, fact97, fact99, fact100, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact102, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact120, fact121, fact125, fact126, fact127, fact130, fact129, fact131, fact132, fact133, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact96) (dec_false fact97) (dec_true fact99) (dec_false fact100) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact102) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact120) (dec_false fact121) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact130) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact135, fact136⟩, realises12⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact137, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact162, fact163, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact137) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact162) (dec_false fact163) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact175, fact176⟩, realises14⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨fact1, fact139, fact177, fact179, fact180, fact12, fact15, fact18, fact21, fact24, fact7, fact28, fact181, fact153, fact42, fact44, fact46, fact49, fact55, fact38, fact182, fact183, fact184, fact185, fact71, fact188, fact74, fact84, fact86, fact88, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true fact1) (dec_true fact139) (dec_true fact177) (dec_false fact179) (dec_false fact180) (dec_false fact12) (dec_false fact15) (dec_false fact18) (dec_false fact21) (dec_false fact24) (dec_false fact7) (dec_false fact28) (dec_false fact181) (dec_true fact153) (dec_false fact42) (dec_false fact44) (dec_false fact46) (dec_true fact49) (dec_false fact55) (dec_false fact38) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact71) (dec_false fact188) (dec_false fact74) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact31, fact94⟩, realises15⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact189, fact190, fact191, fact192, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact193, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact216, fact215, fact217, fact218, fact219, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact193) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact216) (dec_false fact215) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact221, fact222⟩, realises30⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact240, fact241, fact242, fact243, fact244, fact235, fact245, fact246, fact248, fact249, fact250, fact251, fact252, fact255, fact254, fact239, fact256, fact257, fact259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact235) (dec_false fact245) (dec_false fact246) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact255) (dec_false fact254) (dec_false fact239) (dec_true fact256) (dec_true fact257) (dec_true fact259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact260, fact261⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared03.fact118, Shared03.fact117, Shared03.fact135, fact262, fact263, Shared03.fact137, Shared03.fact143, Shared03.fact144, Shared03.fact146, Shared03.fact140, Shared03.fact121, Shared03.fact138, Shared03.fact125, fact152, Shared03.fact124, Shared03.fact113, Shared03.fact133, Shared03.fact130, Shared03.fact136, Shared03.fact129, fact247, fact264, fact265, fact266, Shared03.fact139, fact267, Shared03.fact122, Shared03.fact120, Shared03.fact123, Shared03.fact119, Shared03.fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared03.fact118) (dec_true Shared03.fact117) (dec_true Shared03.fact135) (dec_false fact262) (dec_false fact263) (dec_false Shared03.fact137) (dec_false Shared03.fact143) (dec_false Shared03.fact144) (dec_false Shared03.fact146) (dec_false Shared03.fact140) (dec_false Shared03.fact121) (dec_false Shared03.fact138) (dec_false Shared03.fact125) (dec_true fact152) (dec_false Shared03.fact124) (dec_false Shared03.fact113) (dec_false Shared03.fact133) (dec_true Shared03.fact130) (dec_false Shared03.fact136) (dec_false Shared03.fact129) (dec_false fact247) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false Shared03.fact139) (dec_false fact267) (dec_false Shared03.fact122) (dec_false Shared03.fact120) (dec_true Shared03.fact123) (dec_true Shared03.fact119) (dec_true Shared03.fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared03.fact110, Shared03.fact141⟩, realises73⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact268, fact269, fact272, fact273, fact275, fact278, fact279, fact280, fact281, fact284, fact287, fact288, fact274, fact289, fact290, fact292, fact294, fact297, fact304, fact308, fact311, fact312, fact321, fact322, fact326, fact329, fact328, fact334, fact336, fact340, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact268) (dec_false fact269) (dec_false fact272) (dec_false fact273) (dec_false fact275) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact284) (dec_false fact287) (dec_false fact288) (dec_false fact274) (dec_false fact289) (dec_false fact290) (dec_false fact292) (dec_false fact294) (dec_true fact297) (dec_false fact304) (dec_false fact308) (dec_false fact311) (dec_false fact312) (dec_false fact321) (dec_false fact322) (dec_false fact326) (dec_false fact329) (dec_false fact328) (dec_true fact334) (dec_true fact336) (dec_true fact340) (dec_true fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact347, fact348⟩, realises107⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact349, fact350, fact352, fact353, fact355, fact357, fact358, fact359, fact360, fact362, fact364, fact365, fact354, fact366, fact367, fact369, fact374, fact376, fact378, fact380, fact382, fact383, fact385, fact386, fact388, fact392, fact391, fact396, fact398, fact400, fact405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact349) (dec_false fact350) (dec_false fact352) (dec_false fact353) (dec_false fact355) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact362) (dec_false fact364) (dec_false fact365) (dec_false fact354) (dec_false fact366) (dec_false fact367) (dec_false fact369) (dec_true fact374) (dec_true fact376) (dec_false fact378) (dec_false fact380) (dec_false fact382) (dec_false fact383) (dec_false fact385) (dec_false fact386) (dec_false fact388) (dec_false fact392) (dec_false fact391) (dec_true fact396) (dec_true fact398) (dec_true fact400) (dec_true fact405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact407, fact408⟩, realises112⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact409, fact410, fact411, fact412, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact413, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact436, fact435, fact437, fact438, fact439, fact440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact414) (dec_true fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact413) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact436) (dec_false fact435) (dec_true fact437) (dec_true fact438) (dec_true fact439) (dec_true fact440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact441, fact442⟩, realises132⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact443, fact444, fact445, fact446, fact448, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact447, fact460, fact461, fact463, fact469, fact472, fact473, fact475, fact479, fact480, fact489, fact490, fact491, fact494, fact493, fact497, fact500, fact503, fact506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact448) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact447) (dec_false fact460) (dec_false fact461) (dec_false fact463) (dec_true fact469) (dec_true fact472) (dec_false fact473) (dec_true fact475) (dec_false fact479) (dec_false fact480) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact494) (dec_false fact493) (dec_true fact497) (dec_true fact500) (dec_true fact503) (dec_true fact506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact513, fact516⟩, realises135⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact523, fact525, fact527, fact538, fact540, fact524, fact541, fact542, fact543, fact544, fact521, fact545, fact539, fact546, fact547, fact528, fact548, fact549, fact550, fact520, fact551, fact552, fact553, fact554, fact556, fact557, fact558, fact559, fact560, fact561, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false fact523) (dec_false fact525) (dec_false fact527) (dec_false fact538) (dec_false fact540) (dec_true fact524) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact521) (dec_false fact545) (dec_false fact539) (dec_false fact546) (dec_false fact547) (dec_true fact528) (dec_true fact548) (dec_true fact549) (dec_false fact550) (dec_true fact520) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_true fact560) (dec_true fact561) (dec_true fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact563, fact564⟩, realises139⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
