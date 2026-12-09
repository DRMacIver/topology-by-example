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
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RationalTangentDisc
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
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
import TopologyByExample.Theorems.PolishSpacesClassic1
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
private noncomputable abbrev sp7 := (ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp8 := (ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp9 := (ℕ) × (TopologyByExample.RationalTangentDisc)
private theorem fact0 : PreconnectedSpace (sp0) :=
  propLogic9 _ _ _ Shared02.fact197 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic193 _ _ _ Shared03.fact223 Shared03.fact221 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty (ℕ → unitInterval) := by
  have h7 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h9 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty (sp7) := by
  have h8 : Nonempty (ℕ → unitInterval) := condition2
  let : Nonempty (ℕ → unitInterval) := h8
  have h10 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  let : Nonempty TopologyByExample.RationalTangentDisc := h10
  have h6 : Nonempty (sp7) := inferInstance
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h12 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h12
private theorem fact6 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h11 : Nonempty (sp7) := condition4
  have _h13 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic84 _ _ _ fact1 («conditional_rule.product-path-connected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h16 : Nonempty (sp7) := condition4
  have _h17 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic84 _ _ _ Shared03.fact204 («conditional_rule.product-locally-connected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic115 _ _ _ Shared02.fact266 Shared03.fact221 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact9 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h24 : Nonempty (sp7) := condition4
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic82 _ _ _ Shared02.fact277 («conditional_rule.product-totally-path-disconnected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h28 : Nonempty (sp7) := condition4
  have _h29 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic82 _ _ _ Shared02.fact276 («conditional_rule.product-totally-disconnected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h32 : Nonempty (sp7) := condition4
  have _h33 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic82 _ _ _ Shared02.fact280 («conditional_rule.product-totally-separated» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h36 : Nonempty (sp7) := condition4
  have _h37 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic82 _ _ _ Shared02.fact286 («conditional_rule.product-zero-dimensional» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h40 : Nonempty (sp7) := condition4
  have _h41 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic82 _ _ _ Shared02.fact255 («conditional_rule.product-scattered» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(DiscreteTopology (sp0)) :=
  have _h44 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic45 _ _ Shared02.fact215 («conditional_rule.product-discrete-first-factor» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact16 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h47 : Nonempty (sp7) := condition4
  have _h48 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact251 («conditional_rule.product-punctiform-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h51 : Nonempty (sp7) := condition4
  have _h52 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact186 Shared02.fact271 Shared02.fact222 Shared03.fact219 («conditional_rule.product-cds-polish-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact18 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact19 : ¬(ContractibleSpace (sp0)) :=
  propLogic84 _ _ _ fact18 («conditional_rule.product-contractible» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic116 _ _ _ Shared02.fact218 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(CompactSpace (sp0)) :=
  have _h61 : Nonempty (sp7) := condition4
  have _h62 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic82 _ _ _ Shared02.fact191 («conditional_rule.product-compact» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(LocallyCompactSpace (sp0)) :=
  have _h65 : Nonempty (sp7) := condition4
  have _h66 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact224 («conditional_rule.product-locally-compact-factors» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : SigmaCompactSpace (sp0) :=
  propLogic9 _ _ _ Shared02.fact265 Shared03.fact217 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic83 _ _ _ Shared02.fact239 Shared03.fact218 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic82 _ _ _ Shared02.fact222 («conditional_rule.product-has-isolated-point» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h76 : Nonempty (sp7) := condition4
  have _h77 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic82 _ _ _ Shared02.fact282 («conditional_rule.product-weakly-locally-compact» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact27 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic119 _ _ _ fact26 fact24 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact29 : SecondCountableTopology (sp0) :=
  propLogic9 _ _ _ Shared02.fact260 Shared03.fact201 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : T2Space (sp0) :=
  propLogic9 _ _ _ Shared02.fact272 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact31 : TopologyByExample.KCSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ Shared03.fact216 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact32 : TopologyByExample.WellFilteredSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact33 : BaireSpace (sp0) :=
  have _h92 : Nonempty (sp7) := condition4
  have _h93 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic235 _ _ _ _ _ _ _ Shared02.fact186 Shared03.fact203 fact32 («conditional_rule.product-baire-transfers» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact34 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic54 _ _ _ _ _ _ fact23 fact29 fact30 fact33 fact22 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact35 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact36 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h99 : Nonempty (sp7) := condition4
  have _h100 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact253 («conditional_rule.product-rigid-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h103 : Nonempty (sp7) := condition4
  have _h104 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic216 _ _ _ _ _ Shared03.fact190 Shared03.fact215 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h108 : Nonempty (ℕ → unitInterval) := condition2
  have _h109 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic138 _ _ _ Shared02.fact249 Shared01.fact252 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact39 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h111 : Nonempty (sp7) := condition4
  have _h112 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ fact38 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h115 : Nonempty (sp7) := condition4
  have _h116 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact211 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact41 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h119 : Nonempty (sp7) := condition4
  have _h120 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact216 («conditional_rule.product-finite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h123 : Nonempty (sp7) := condition4
  have _h124 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact206 («conditional_rule.product-countable-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h127 : Nonempty (sp7) := condition4
  have _h128 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact281 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic9 _ _ _ Shared02.fact185 Shared03.fact197 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic9 _ _ _ Shared02.fact263 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact46 : ¬(PreconnectedSpace (sp8)) :=
  have _h135 : Nonempty (ℕ → unitInterval) := condition2
  have _h136 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact47 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h139 : Nonempty (ℕ → unitInterval) := condition2
  have _h140 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact48 : LocallyConnectedSpace (sp8) :=
  propLogic59 _ _ _ Shared02.fact227 Shared02.fact230 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact49 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact50 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic49 _ _ _ Shared01.fact108 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact51 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact50 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact52 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact249 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact53 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact275 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact54 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact279 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact285 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact56 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact254 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact57 : ¬(DiscreteTopology (sp8)) :=
  propLogic49 _ _ _ Shared02.fact214 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact58 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact250 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact59 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact60 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact61 : ¬(CompactSpace (sp8)) :=
  propLogic52 _ _ _ Shared02.fact188 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact62 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic52 _ _ _ Shared02.fact223 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact63 : SigmaCompactSpace (sp8) :=
  propLogic59 _ _ _ Shared02.fact235 Shared02.fact264 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact64 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact237 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact65 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic56 _ _ _ Shared02.fact221 Shared01.fact244 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact66 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h179 : Nonempty (ℕ → unitInterval) := condition2
  have _h180 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic236 _ _ _ _ _ Shared01.fact113 Shared02.fact223 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact68 : SecondCountableTopology (sp8) :=
  propLogic59 _ _ _ Shared02.fact200 Shared02.fact259 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact69 : T2Space (sp8) :=
  propLogic59 _ _ _ Shared02.fact233 Shared02.fact269 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact70 : BaireSpace (sp8) :=
  propLogic59 _ _ _ Shared02.fact234 Shared01.fact224 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact71 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic54 _ _ _ _ _ _ fact63 fact68 fact69 fact70 fact62 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp8)))
private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact73 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic57 _ _ _ Shared02.fact252 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact74 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic49 _ _ _ Shared01.fact107 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h199 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h196 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact68 fact74 h199
  exact h196
private theorem fact76 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact210 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact77 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact209 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact78 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact205 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact79 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic49 _ _ _ Shared02.fact204 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact80 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic59 _ _ _ Shared02.fact183 Shared02.fact184 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact81 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic59 _ _ _ Shared02.fact262 Shared02.fact258 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact82 : PreconnectedSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact197 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact83 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact243 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty TopologyByExample.CombSpace := by
  have h218 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h218
private theorem fact85 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h217 : Nonempty (sp7) := condition4
  have _h219 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic84 _ _ _ Shared01.fact24 («conditional_rule.product-locally-connected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic115 _ _ _ Shared02.fact266 Shared01.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact88 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h226 : Nonempty (sp7) := condition4
  have _h227 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic84 _ _ _ Shared01.fact41 («conditional_rule.product-totally-path-disconnected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact89 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h230 : Nonempty (sp7) := condition4
  have _h231 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic84 _ _ _ Shared01.fact36 («conditional_rule.product-totally-disconnected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact90 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h234 : Nonempty (sp7) := condition4
  have _h235 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic84 _ _ _ Shared01.fact42 («conditional_rule.product-totally-separated» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h238 : Nonempty (sp7) := condition4
  have _h239 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic84 _ _ _ Shared01.fact45 («conditional_rule.product-zero-dimensional» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h242 : Nonempty (sp7) := condition4
  have _h243 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic84 _ _ _ Shared01.fact39 («conditional_rule.product-scattered» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact93 : ¬(DiscreteTopology (sp2)) :=
  have _h246 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic45 _ _ Shared02.fact215 («conditional_rule.product-discrete-first-factor» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact94 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h249 : Nonempty (sp7) := condition4
  have _h250 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic118 _ _ _ Shared01.fact37 («conditional_rule.product-punctiform-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact95 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h253 : Nonempty (sp7) := condition4
  have _h254 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact186 Shared02.fact271 Shared02.fact222 Shared01.fact36 («conditional_rule.product-cds-polish-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact97 : ContractibleSpace (sp7) :=
  propLogic59 _ _ _ Shared02.fact236 fact96 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact98 : ContractibleSpace (sp2) :=
  propLogic81 _ _ _ fact97 Shared01.fact12 («conditional_rule.product-contractible» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic116 _ _ _ Shared02.fact218 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(CompactSpace (sp2)) :=
  have _h263 : Nonempty (sp7) := condition4
  have _h264 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic82 _ _ _ Shared02.fact191 («conditional_rule.product-compact» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact101 : ¬(LocallyCompactSpace (sp2)) :=
  have _h267 : Nonempty (sp7) := condition4
  have _h268 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic116 _ _ _ Shared02.fact224 («conditional_rule.product-locally-compact-factors» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact102 : SigmaCompactSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact265 Shared01.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact103 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic83 _ _ _ Shared02.fact239 Shared01.fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic84 _ _ _ Shared01.fact28 («conditional_rule.product-has-isolated-point» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h278 : Nonempty (sp7) := condition4
  have _h279 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic82 _ _ _ Shared02.fact282 («conditional_rule.product-weakly-locally-compact» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact106 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic119 _ _ _ fact105 fact103 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact107 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact108 : SecondCountableTopology (sp2) :=
  propLogic9 _ _ _ Shared02.fact260 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : T2Space (sp2) :=
  propLogic9 _ _ _ Shared02.fact272 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact110 : BaireSpace (sp2) :=
  have _h290 : Nonempty (sp7) := condition4
  have _h291 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic235 _ _ _ _ _ _ _ Shared02.fact186 Shared01.fact33 Shared01.fact44 («conditional_rule.product-baire-transfers» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact111 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic54 _ _ _ _ _ _ fact102 fact108 fact109 fact110 fact101 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact112 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact107 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact113 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h297 : Nonempty (sp7) := condition4
  have _h298 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic118 _ _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact114 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h301 : Nonempty (sp7) := condition4
  have _h302 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic216 _ _ _ _ _ Shared01.fact1 Shared01.fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact115 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h305 : Nonempty (sp7) := condition4
  have _h306 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic115 _ _ _ Shared02.fact277 Shared01.fact41 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact116 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h309 : Nonempty (sp7) := condition4
  have _h310 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic116 _ _ _ Shared02.fact211 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact117 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h313 : Nonempty (sp7) := condition4
  have _h314 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic116 _ _ _ Shared02.fact216 («conditional_rule.product-finite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact118 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h317 : Nonempty (sp7) := condition4
  have _h318 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic116 _ _ _ Shared02.fact206 («conditional_rule.product-countable-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact119 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h321 : Nonempty (sp7) := condition4
  have _h322 : Nonempty TopologyByExample.CombSpace := condition84
  propLogic116 _ _ _ Shared02.fact281 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact185 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact121 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact263 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact122 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic138 _ _ _ Shared01.fact135 Shared01.fact243 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact123 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact122 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact124 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  have _h333 : Nonempty (ℕ → unitInterval) := condition2
  have _h334 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic48 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact234 Shared02.fact268 Shared02.fact221 Shared01.fact258 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact125 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic119 _ _ _ Shared02.fact282 Shared02.fact239 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp7)) (h2 := h2))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact127 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic70 _ _ _ _ _ Shared02.fact197 Shared02.fact260 Shared02.fact186 fact125 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact129 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h345 : Nonempty (ℕ → unitInterval) := condition2
  have _h346 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic150 _ _ _ _ _ Shared01.fact86 Shared01.fact111 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty (sp8) := by
  have h350 : Nonempty (ℕ → unitInterval) := condition2
  let : Nonempty (ℕ → unitInterval) := h350
  have h349 : Nonempty (sp8) := inferInstance
  exact h349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty Bool := by
  have h353 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h353
  have h352 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h353
    exact (inferInstance))
  exact h352
private theorem fact132 : ¬(PreconnectedSpace (sp5)) :=
  have _h351 : Nonempty (sp8) := condition130
  have _h354 : Nonempty Bool := condition131
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (sp8)) (Y := (Bool)))
private theorem fact133 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h357 : Nonempty (sp8) := condition130
  have _h358 : Nonempty Bool := condition131
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (sp8)) (Y := (Bool)))
private theorem fact134 : LocallyConnectedSpace (sp5) :=
  propLogic81 _ _ _ fact48 Shared03.fact62 («conditional_rule.sum-locally-connected» (X := (sp8)) (Y := (Bool)))
private theorem fact135 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact136 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic82 _ _ _ fact50 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp8)) (Y := (Bool)))
private theorem fact137 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic82 _ _ _ fact52 («conditional_rule.sum-totally-path-disconnected» (X := (sp8)) (Y := (Bool)))
private theorem fact139 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic82 _ _ _ fact53 («conditional_rule.sum-totally-disconnected» (X := (sp8)) (Y := (Bool)))
private theorem fact140 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic82 _ _ _ fact54 («conditional_rule.sum-totally-separated» (X := (sp8)) (Y := (Bool)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic82 _ _ _ fact55 («conditional_rule.sum-zero-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic82 _ _ _ fact56 («conditional_rule.sum-scattered» (X := (sp8)) (Y := (Bool)))
private theorem fact143 : ¬(DiscreteTopology (sp5)) :=
  propLogic82 _ _ _ fact57 («conditional_rule.sum-discrete» (X := (sp8)) (Y := (Bool)))
private theorem fact144 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic82 _ _ _ fact58 («conditional_rule.sum-punctiform» (X := (sp8)) (Y := (Bool)))
private theorem fact145 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact146 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact147 : ¬(CompactSpace (sp5)) :=
  propLogic82 _ _ _ fact61 («conditional_rule.sum-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact148 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic82 _ _ _ fact62 («conditional_rule.sum-locally-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact149 : SigmaCompactSpace (sp5) :=
  propLogic81 _ _ _ fact63 Shared03.fact71 («conditional_rule.sum-sigma-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact150 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic84 _ _ _ Shared03.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact151 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic100 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp8)) (Y := (Bool)))
private theorem fact152 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h397 : Nonempty (sp8) := condition130
  have _h398 : Nonempty Bool := condition131
  propLogic160 _ _ _ _ _ fact53 Shared03.fact65 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp8)) (Y := (Bool)))
private theorem fact153 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact154 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic163 _ _ _ _ _ _ _ _ _ _ fact81 Shared03.fact70 fact65 Shared03.fact38 fact71 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp8)) (Y := (Bool)))
private theorem fact155 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact153 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact156 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic118 _ _ _ Shared03.fact68 («conditional_rule.sum-not-rigid-clauses» (X := (sp8)) (Y := (Bool)))
private theorem fact157 : SecondCountableTopology (sp5) :=
  propLogic81 _ _ _ fact68 Shared03.fact69 («conditional_rule.sum-second-countable» (X := (sp8)) (Y := (Bool)))
private theorem fact158 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic82 _ _ _ fact74 («conditional_rule.sum-embeddable-in-real-line» (X := (sp8)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h413 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h408 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact157 fact158 h413
  exact h408
private theorem fact160 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic82 _ _ _ fact76 («conditional_rule.sum-dim-at-most-one» (X := (sp8)) (Y := (Bool)))
private theorem fact161 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic82 _ _ _ fact77 («conditional_rule.sum-finite-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact162 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic82 _ _ _ fact78 («conditional_rule.sum-countable-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact163 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic82 _ _ _ fact79 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact164 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic81 _ _ _ fact80 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := (sp8)) (Y := (Bool)))
private theorem fact165 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic81 _ _ _ fact81 Shared03.fact70 («conditional_rule.sum-separable» (X := (sp8)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition166 : Nonempty ℕ := by
  have h428 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h428
  have h427 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h428
    exact (inferInstance))
  exact h427
private theorem fact167 : ¬(PreconnectedSpace (sp9)) :=
  have _h429 : Nonempty ℕ := condition166
  have _h430 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic49 _ _ _ Shared02.fact10 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h433 : Nonempty ℕ := condition166
  have _h434 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic49 _ _ _ Shared02.fact11 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : LocallyConnectedSpace (sp9) :=
  propLogic40 _ _ _ Shared03.fact158 Shared02.fact230 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact170 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic138 _ _ _ Shared02.fact9 Shared01.fact243 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact171 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact170 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact172 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h443 : Nonempty ℕ := condition166
  have _h444 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic52 _ _ _ Shared01.fact252 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : ¬(TotallyDisconnectedSpace (sp9)) :=
  have _h447 : Nonempty ℕ := condition166
  have _h448 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic52 _ _ _ Shared01.fact258 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : ¬(TotallySeparatedSpace (sp9)) :=
  have _h451 : Nonempty ℕ := condition166
  have _h452 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic52 _ _ _ Shared01.fact259 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h455 : Nonempty ℕ := condition166
  have _h456 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic52 _ _ _ Shared01.fact261 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact176 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  have _h459 : Nonempty ℕ := condition166
  have _h460 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic52 _ _ _ Shared01.fact255 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : ¬(DiscreteTopology (sp9)) :=
  have _h463 : Nonempty ℕ := condition166
  propLogic45 _ _ Shared01.fact235 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  have _h466 : Nonempty ℕ := condition166
  have _h467 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic46 _ _ _ Shared01.fact253 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : SigmaCompactSpace (sp9) :=
  propLogic40 _ _ _ Shared03.fact179 Shared02.fact264 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ Shared02.fact256 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : RegularSpace (sp9) :=
  propLogic40 _ _ _ Shared02.fact34 fact180 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : T1Space (sp9) :=
  propLogic40 _ _ _ Shared03.fact110 Shared02.fact270 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  have _h479 : Nonempty ℕ := condition166
  have _h480 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic46 _ _ _ Shared01.fact234 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact184 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic80 _ _ _ _ _ fact179 fact181 fact182 fact183 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp9)))
private theorem fact185 : ¬(ContractibleSpace (sp9)) :=
  propLogic49 _ _ _ Shared02.fact12 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact186 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic57 _ _ _ Shared02.fact19 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : ¬(CompactSpace (sp9)) :=
  have _h488 : Nonempty ℕ := condition166
  have _h489 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic49 _ _ _ Shared03.fact99 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact188 : ¬(LocallyCompactSpace (sp9)) :=
  have _h492 : Nonempty ℕ := condition166
  have _h493 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic46 _ _ _ Shared02.fact223 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact189 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic56 _ _ _ Shared03.fact170 Shared02.fact238 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact190 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic52 _ _ _ Shared01.fact244 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact192 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h500 : Nonempty ℕ := condition166
  have _h501 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic162 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact184 Shared02.fact196 fact191 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact194 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h506 : Nonempty ℕ := condition166
  have _h507 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic42 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact184 Shared03.fact117 Shared02.fact196 Shared02.fact259 fact191 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact193 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact196 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h512 : Nonempty ℕ := condition166
  have _h513 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic57 _ _ _ Shared02.fact35 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact197 : SecondCountableTopology (sp9) :=
  propLogic40 _ _ _ Shared03.fact121 Shared02.fact259 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact198 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  have _h519 : Nonempty ℕ := condition166
  have _h520 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic46 _ _ _ Shared01.fact236 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h522 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h515 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact197 fact198 h522
  exact h515
private theorem fact200 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic173 _ _ _ _ _ _ _ _ Shared03.fact80 Shared01.fact237 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact201 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic40 _ _ _ Shared03.fact94 Shared01.fact233 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact202 : CompletelyNormalSpace (sp9) :=
  have _h529 : Nonempty ℕ := condition166
  propLogic107 _ _ _ Shared03.fact80 Shared01.fact229 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact203 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic19 _ _ _ _ fact197 fact202 fact201 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp9)))
private theorem fact204 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic40 _ _ _ Shared03.fact130 Shared02.fact184 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact205 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic40 _ _ _ Shared03.fact117 Shared02.fact258 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact206 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic33 _ _ _ Shared02.fact228 Shared01.fact235 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact207 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ Shared01.fact239 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact208 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact209 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h545 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h544 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic237 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared02.fact196 Shared02.fact258 Shared01.fact236 h545
  exact h544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition211 : Nonempty (ℕ → Bool) := by
  have h548 : Nonempty (ℕ → Bool) := inferInstance
  exact h548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition212 : Nonempty TopologyByExample.MetricFan := by
  have h550 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition213 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := by
  have h549 : Nonempty (ℕ → Bool) := condition211
  let : Nonempty (ℕ → Bool) := h549
  have h551 : Nonempty TopologyByExample.MetricFan := condition212
  let : Nonempty TopologyByExample.MetricFan := h551
  have h547 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  exact h547
private theorem fact214 : ¬(PreconnectedSpace (sp1)) :=
  have _h552 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition213
  have _h553 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic60 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h556 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition213
  have _h557 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact216 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic82 _ _ _ Shared00.fact302 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact217 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact218 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic84 _ _ _ Shared03.fact212 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact219 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact218 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact220 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic81 _ _ _ Shared00.fact313 Shared03.fact223 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic84 _ _ _ Shared03.fact219 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact222 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic84 _ _ _ Shared03.fact226 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact223 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic84 _ _ _ Shared03.fact228 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact224 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic82 _ _ _ Shared00.fact306 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact225 : ¬(DiscreteTopology (sp1)) :=
  propLogic82 _ _ _ Shared00.fact299 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact226 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic84 _ _ _ Shared03.fact220 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact228 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact214 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact229 : ¬(CompactSpace (sp1)) :=
  propLogic82 _ _ _ Shared00.fact277 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic82 _ _ _ Shared00.fact290 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : SigmaCompactSpace (sp1) :=
  propLogic81 _ _ _ Shared00.fact283 Shared03.fact217 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic82 _ _ _ Shared00.fact304 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic83 _ _ _ Shared00.fact301 Shared03.fact214 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition234 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h597 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h597
private theorem fact235 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h596 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition213
  have _h598 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition234
  propLogic203 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact311 Shared03.fact200 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact237 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h603 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition213
  have _h604 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition234
  propLogic204 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact308 Shared03.fact202 Shared00.fact311 Shared03.fact200 Shared00.fact291 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact239 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic116 _ _ _ Shared00.fact305 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : SecondCountableTopology (sp1) :=
  propLogic81 _ _ _ Shared00.fact286 Shared03.fact201 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic84 _ _ _ Shared03.fact210 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h615 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h610 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact240 fact241 h615
  exact h610
private theorem fact243 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic81 _ _ _ Shared00.fact298 Shared03.fact206 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact244 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic81 _ _ _ Shared00.fact300 Shared03.fact207 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic81 _ _ _ Shared00.fact294 Shared03.fact208 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic81 _ _ _ Shared00.fact314 Shared03.fact227 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic81 _ _ _ Shared00.fact272 Shared03.fact197 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic81 _ _ _ Shared00.fact308 Shared03.fact202 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition249 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h630 : Nonempty (ℕ → Bool) := condition211
  let : Nonempty (ℕ → Bool) := h630
  have h631 : Nonempty ℕ := condition166
  let : Nonempty ℕ := h631
  have h629 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h629
private theorem fact250 : ¬(PreconnectedSpace (sp6)) :=
  have _h632 : Nonempty ((ℕ → Bool) × (ℕ)) := condition249
  have _h633 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic60 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact251 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h636 : Nonempty ((ℕ → Bool) × (ℕ)) := condition249
  have _h637 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic82 _ _ _ Shared03.fact162 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact254 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic84 _ _ _ Shared03.fact212 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact254 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact256 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact188 Shared03.fact223 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact219 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact258 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact226 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact259 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact228 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic82 _ _ _ Shared03.fact175 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact261 : ¬(DiscreteTopology (sp6)) :=
  propLogic82 _ _ _ Shared03.fact152 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact262 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact220 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact263 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact264 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact250 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact265 : ¬(CompactSpace (sp6)) :=
  propLogic82 _ _ _ Shared03.fact128 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact266 : LocallyCompactSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact160 Shared03.fact203 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : SigmaCompactSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact180 Shared03.fact217 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic82 _ _ _ Shared03.fact171 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic83 _ _ _ Shared03.fact154 Shared03.fact214 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h676 : Nonempty ((ℕ → Bool) × (ℕ)) := condition249
  have _h677 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition234
  propLogic203 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact185 Shared03.fact200 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact272 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h682 : Nonempty ((ℕ → Bool) × (ℕ)) := condition249
  have _h683 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition234
  propLogic220 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact178 Shared03.fact202 Shared03.fact185 Shared03.fact200 Shared03.fact205 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact273 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact271 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact274 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic116 _ _ _ Shared03.fact173 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact275 : SecondCountableTopology (sp6) :=
  propLogic81 _ _ _ Shared03.fact176 Shared03.fact201 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact276 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic84 _ _ _ Shared03.fact210 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h694 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h689 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact275 fact276 h694
  exact h689
private theorem fact278 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact151 Shared03.fact206 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact279 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact153 Shared03.fact207 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact280 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact146 Shared03.fact208 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact189 Shared03.fact227 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact282 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact131 Shared03.fact197 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact283 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact178 Shared03.fact202 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact284 : ¬(PreconnectedSpace (sp3)) :=
  have _h708 : Nonempty TopologyByExample.MetricFan := condition212
  have _h709 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact285 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h712 : Nonempty TopologyByExample.MetricFan := condition212
  have _h713 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact286 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact164 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact287 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact284 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact288 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic84 _ _ _ Shared03.fact212 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact288 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact290 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact175 Shared03.fact223 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic84 _ _ _ Shared03.fact219 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact292 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic84 _ _ _ Shared03.fact226 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact293 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic84 _ _ _ Shared03.fact228 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact294 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic84 _ _ _ Shared03.fact225 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : ¬(DiscreteTopology (sp3)) :=
  propLogic82 _ _ _ Shared01.fact160 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact296 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic84 _ _ _ Shared03.fact220 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact297 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact285 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact298 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact284 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact299 : ¬(CompactSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact150 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact146 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact301 : SigmaCompactSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact170 Shared03.fact217 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact165 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact303 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic158 _ _ _ Shared01.fact163 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact304 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h752 : Nonempty TopologyByExample.MetricFan := condition212
  have _h753 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition234
  propLogic203 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact174 Shared03.fact200 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact305 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact306 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic184 _ _ _ _ _ _ _ Shared01.fact168 Shared03.fact201 Shared01.fact151 Shared01.fact160 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact307 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact305 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact308 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic116 _ _ _ Shared01.fact167 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : SecondCountableTopology (sp3) :=
  propLogic81 _ _ _ Shared01.fact168 Shared03.fact201 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact310 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic84 _ _ _ Shared03.fact210 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h768 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h763 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact309 fact310 h768
  exact h763
private theorem fact312 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact159 Shared03.fact206 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact313 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact161 Shared03.fact207 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact314 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact157 Shared03.fact208 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact315 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact176 Shared03.fact227 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact316 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact153 Shared03.fact197 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact317 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact169 Shared03.fact202 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition318 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h783 : Nonempty ℕ := condition166
  let : Nonempty ℕ := h783
  have h782 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h782
private theorem fact319 : ¬(PreconnectedSpace (sp4)) :=
  have _h784 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition318
  have _h785 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic60 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact320 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h788 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition318
  have _h789 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact321 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact204 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact323 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic84 _ _ _ Shared03.fact212 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact324 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact323 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact325 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic81 _ _ _ Shared02.fact446 Shared03.fact223 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact326 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact219 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact327 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact226 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact328 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact228 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact225 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact330 : ¬(DiscreteTopology (sp4)) :=
  propLogic84 _ _ _ Shared03.fact209 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact331 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact220 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact332 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact333 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact319 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact334 : ¬(CompactSpace (sp4)) :=
  propLogic82 _ _ _ Shared02.fact406 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact335 : LocallyCompactSpace (sp4) :=
  propLogic81 _ _ _ Shared02.fact428 Shared03.fact203 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact336 : SigmaCompactSpace (sp4) :=
  propLogic81 _ _ _ Shared02.fact442 Shared03.fact217 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact337 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact218 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact338 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic158 _ _ _ Shared02.fact426 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact339 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h828 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition318
  have _h829 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition234
  propLogic203 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact443 Shared03.fact200 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact340 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact341 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic184 _ _ _ _ _ _ _ Shared02.fact438 Shared03.fact201 Shared02.fact437 Shared02.fact421 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact342 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact340 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact343 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic118 _ _ _ Shared03.fact222 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact344 : SecondCountableTopology (sp4) :=
  propLogic81 _ _ _ Shared02.fact438 Shared03.fact201 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact345 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic84 _ _ _ Shared03.fact210 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h844 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h839 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact344 fact345 h844
  exact h839
private theorem fact347 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic81 _ _ _ Shared02.fact419 Shared03.fact206 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact348 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic81 _ _ _ Shared02.fact423 Shared03.fact207 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact349 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic81 _ _ _ Shared02.fact417 Shared03.fact208 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact350 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic81 _ _ _ Shared02.fact448 Shared03.fact227 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact351 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic81 _ _ _ Shared02.fact415 Shared03.fact197 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact352 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic81 _ _ _ Shared02.fact440 Shared03.fact202 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition353 : Nonempty ℝ := by
  have h858 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h858
private theorem fact354 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h859 : Nonempty ℝ := condition353
  have _h860 : Nonempty ℝ := condition353
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact355 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h863 : Nonempty ℝ := condition353
  have _h864 : Nonempty ℝ := condition353
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact356 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact354 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact357 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ)) :=
  propLogic0 _ _ _ Shared02.fact305 Shared02.fact307 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ ℝ)))
private theorem fact358 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic66 _ _ Shared02.fact160 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact359 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic66 _ _ Shared02.fact137 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact360 : ¬(ContractibleSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact355 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact361 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic5 _ _ fact354 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact362 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic66 _ _ Shared03.fact229 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact363 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ Shared02.fact148 Shared02.fact148 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact364 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ Shared02.fact167 Shared02.fact167 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact365 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact366 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact367 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact368 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic69 _ _ Shared02.fact157 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact369 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := TopologyByExample.PolishSpaces.puncturedOpenInterval_linearlyOrderable
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact0, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact27, fact28, fact34, fact35, fact36, fact37, fact39, fact40, fact41, fact42, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact0) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact44, fact45⟩, realises10⟩
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact46, fact47, fact48, fact49, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact50, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact71, fact72, fact73, fact75, fact74, fact76, fact77, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact46) (dec_false fact47) (dec_true fact48) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact50) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_false fact74) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact80, fact81⟩, realises12⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact82, fact83, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact106, fact107, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact82) (dec_true fact83) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact106) (dec_false fact107) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact120, fact121⟩, realises14⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared02.fact197, Shared02.fact243, Shared02.fact231, fact122, fact123, Shared02.fact277, Shared02.fact276, Shared02.fact280, Shared02.fact286, Shared02.fact255, Shared02.fact215, Shared02.fact251, fact124, fact97, Shared02.fact218, Shared02.fact191, Shared02.fact224, Shared02.fact265, Shared02.fact239, Shared02.fact222, fact125, fact126, fact127, fact128, Shared02.fact253, fact129, fact38, Shared02.fact211, Shared02.fact216, Shared02.fact206, Shared02.fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared02.fact197) (dec_true Shared02.fact243) (dec_true Shared02.fact231) (dec_false fact122) (dec_false fact123) (dec_false Shared02.fact277) (dec_false Shared02.fact276) (dec_false Shared02.fact280) (dec_false Shared02.fact286) (dec_false Shared02.fact255) (dec_false Shared02.fact215) (dec_false Shared02.fact251) (dec_false fact124) (dec_true fact97) (dec_false Shared02.fact218) (dec_false Shared02.fact191) (dec_false Shared02.fact224) (dec_true Shared02.fact265) (dec_false Shared02.fact239) (dec_false Shared02.fact222) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false Shared02.fact253) (dec_false fact129) (dec_false fact38) (dec_false Shared02.fact211) (dec_false Shared02.fact216) (dec_false Shared02.fact206) (dec_false Shared02.fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared02.fact185, Shared02.fact263⟩, realises15⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact132, fact133, fact134, fact135, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact136, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact159, fact158, fact160, fact161, fact162, fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact136) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact159) (dec_false fact158) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact164, fact165⟩, realises30⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact184, fact185, fact186, fact187, fact188, fact179, fact189, fact190, fact192, fact193, fact194, fact195, fact196, fact199, fact198, fact183, fact200, fact201, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact179) (dec_false fact189) (dec_false fact190) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact199) (dec_false fact198) (dec_false fact183) (dec_true fact200) (dec_true fact201) (dec_true fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact204, fact205⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared02.fact196, Shared02.fact195, Shared02.fact230, fact206, fact207, Shared01.fact252, Shared01.fact258, Shared01.fact259, Shared01.fact261, Shared01.fact255, Shared01.fact235, Shared01.fact253, Shared01.fact239, fact96, Shared02.fact217, Shared02.fact188, Shared02.fact223, Shared02.fact264, Shared02.fact238, Shared01.fact244, fact191, fact208, Shared02.fact257, fact209, Shared01.fact254, fact210, Shared01.fact236, Shared01.fact234, Shared01.fact237, Shared01.fact233, Shared01.fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared02.fact196) (dec_true Shared02.fact195) (dec_true Shared02.fact230) (dec_false fact206) (dec_false fact207) (dec_false Shared01.fact252) (dec_false Shared01.fact258) (dec_false Shared01.fact259) (dec_false Shared01.fact261) (dec_false Shared01.fact255) (dec_false Shared01.fact235) (dec_false Shared01.fact253) (dec_false Shared01.fact239) (dec_true fact96) (dec_false Shared02.fact217) (dec_false Shared02.fact188) (dec_false Shared02.fact223) (dec_true Shared02.fact264) (dec_false Shared02.fact238) (dec_false Shared01.fact244) (dec_false fact191) (dec_false fact208) (dec_false Shared02.fact257) (dec_false fact209) (dec_false Shared01.fact254) (dec_false fact210) (dec_false Shared01.fact236) (dec_false Shared01.fact234) (dec_true Shared01.fact237) (dec_true Shared01.fact233) (dec_true Shared01.fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared02.fact184, Shared02.fact258⟩, realises73⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact214, fact215, fact216, fact217, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact218, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact235, fact236, fact237, fact238, fact239, fact242, fact241, fact243, fact244, fact245, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact218) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact242) (dec_false fact241) (dec_true fact243) (dec_true fact244) (dec_true fact245) (dec_true fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact247, fact248⟩, realises107⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact250, fact251, fact252, fact253, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact254, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact277, fact276, fact278, fact279, fact280, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact254) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact277) (dec_false fact276) (dec_true fact278) (dec_true fact279) (dec_true fact280) (dec_true fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact282, fact283⟩, realises112⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact284, fact285, fact286, fact287, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact288, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact311, fact310, fact312, fact313, fact314, fact315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact288) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact311) (dec_false fact310) (dec_true fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact316, fact317⟩, realises132⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact319, fact320, fact321, fact322, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact323, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact346, fact345, fact347, fact348, fact349, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact323) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_true fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact346) (dec_false fact345) (dec_true fact347) (dec_true fact348) (dec_true fact349) (dec_true fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact351, fact352⟩, realises135⟩
-- 0010000000001000110011110111111: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ))) ∧ (LocallyConnectedSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ))) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ)) ∧ (¬(ContractibleSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ))) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (LocallyCompactSpace (ℝ ⊕ ℝ)) ∧ (SigmaCompactSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ)) := ⟨fact354, fact355, Shared02.fact298, fact356, fact357, Shared02.fact307, Shared02.fact306, Shared02.fact308, Shared02.fact313, fact358, fact359, Shared02.fact300, Shared02.fact296, fact360, fact361, fact362, fact363, fact364, Shared02.fact299, Shared02.fact297, fact367, fact366, Shared02.fact288, fact365, fact368, fact369, Shared02.fact292, Shared02.fact291, Shared02.fact294, Shared02.fact289, Shared02.fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact354) (dec_false fact355) (dec_true Shared02.fact298) (dec_false fact356) (dec_false fact357) (dec_false Shared02.fact307) (dec_false Shared02.fact306) (dec_false Shared02.fact308) (dec_false Shared02.fact313) (dec_false fact358) (dec_false fact359) (dec_false Shared02.fact300) (dec_true Shared02.fact296) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_true fact364) (dec_false Shared02.fact299) (dec_false Shared02.fact297) (dec_true fact367) (dec_true fact366) (dec_true Shared02.fact288) (dec_true fact365) (dec_false fact368) (dec_true fact369) (dec_true Shared02.fact292) (dec_true Shared02.fact291) (dec_true Shared02.fact294) (dec_true Shared02.fact289) (dec_true Shared02.fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, ⟨Shared02.fact287, Shared02.fact301⟩, realises182⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
