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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
private noncomputable abbrev sp5 := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp6 := (OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp7 := (ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp8 := (ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp9 := (ℕ) × (TopologyByExample.RationalTangentDisc)
private theorem fact0 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact245 Shared01.fact345 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic105 _ _ _ Shared01.fact368 Shared01.fact366 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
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
  propLogic98 _ _ _ fact1 («conditional_rule.product-path-connected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h16 : Nonempty (sp7) := condition4
  have _h17 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic98 _ _ _ Shared01.fact349 («conditional_rule.product-locally-connected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic113 _ _ _ Shared01.fact314 Shared01.fact366 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact9 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h24 : Nonempty (sp7) := condition4
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic100 _ _ _ Shared01.fact325 («conditional_rule.product-totally-path-disconnected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h28 : Nonempty (sp7) := condition4
  have _h29 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic100 _ _ _ Shared01.fact324 («conditional_rule.product-totally-disconnected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h32 : Nonempty (sp7) := condition4
  have _h33 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic100 _ _ _ Shared01.fact328 («conditional_rule.product-totally-separated» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h36 : Nonempty (sp7) := condition4
  have _h37 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic100 _ _ _ Shared01.fact334 («conditional_rule.product-zero-dimensional» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h40 : Nonempty (sp7) := condition4
  have _h41 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic100 _ _ _ Shared01.fact303 («conditional_rule.product-scattered» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(DiscreteTopology (sp0)) :=
  have _h44 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic61 _ _ Shared01.fact263 («conditional_rule.product-discrete-first-factor» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact16 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h47 : Nonempty (sp7) := condition4
  have _h48 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic114 _ _ _ Shared01.fact299 («conditional_rule.product-punctiform-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h51 : Nonempty (sp7) := condition4
  have _h52 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact234 Shared01.fact319 Shared01.fact270 Shared01.fact364 («conditional_rule.product-cds-polish-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact18 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact19 : ¬(ContractibleSpace (sp0)) :=
  propLogic98 _ _ _ fact18 («conditional_rule.product-contractible» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic114 _ _ _ Shared01.fact266 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(CompactSpace (sp0)) :=
  have _h61 : Nonempty (sp7) := condition4
  have _h62 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic100 _ _ _ Shared01.fact239 («conditional_rule.product-compact» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(LocallyCompactSpace (sp0)) :=
  have _h65 : Nonempty (sp7) := condition4
  have _h66 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic114 _ _ _ Shared01.fact272 («conditional_rule.product-locally-compact-factors» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact313 Shared01.fact362 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic111 _ _ _ Shared01.fact287 Shared01.fact363 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic100 _ _ _ Shared01.fact270 («conditional_rule.product-has-isolated-point» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h76 : Nonempty (sp7) := condition4
  have _h77 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic100 _ _ _ Shared01.fact330 («conditional_rule.product-weakly-locally-compact» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact27 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic117 _ _ _ fact26 fact24 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact29 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ Shared01.fact308 Shared01.fact346 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : T2Space (sp0) :=
  propLogic1 _ _ _ Shared01.fact320 Shared01.fact361 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic93 _ _ _ _ _ fact23 fact29 fact30 fact22 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact32 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact33 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h91 : Nonempty (sp7) := condition4
  have _h92 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic114 _ _ _ Shared01.fact301 («conditional_rule.product-rigid-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact34 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h95 : Nonempty (sp7) := condition4
  have _h96 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic223 _ _ _ _ _ Shared01.fact335 Shared01.fact360 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact35 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h100 : Nonempty (ℕ → unitInterval) := condition2
  have _h101 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic137 _ _ _ Shared03.fact447 Shared02.fact176 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact36 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h103 : Nonempty (sp7) := condition4
  have _h104 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic114 _ _ _ fact35 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h107 : Nonempty (sp7) := condition4
  have _h108 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic114 _ _ _ Shared01.fact259 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h111 : Nonempty (sp7) := condition4
  have _h112 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic114 _ _ _ Shared01.fact264 («conditional_rule.product-finite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h115 : Nonempty (sp7) := condition4
  have _h116 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic114 _ _ _ Shared01.fact254 («conditional_rule.product-countable-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h119 : Nonempty (sp7) := condition4
  have _h120 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic114 _ _ _ Shared01.fact329 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact41 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact233 Shared01.fact342 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact311 Shared01.fact347 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : ¬(PreconnectedSpace (sp8)) :=
  have _h127 : Nonempty (ℕ → unitInterval) := condition2
  have _h128 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact44 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h131 : Nonempty (ℕ → unitInterval) := condition2
  have _h132 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact45 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact46 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ Shared03.fact421 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact47 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact48 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact49 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic65 _ _ _ Shared01.fact285 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact50 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h145 : Nonempty (ℕ → unitInterval) := condition2
  have _h146 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic229 _ _ _ _ _ Shared00.fact124 Shared03.fact399 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact51 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact53 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic78 _ _ _ Shared01.fact300 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h155 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h154 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) Shared03.fact394 Shared03.fact418 h155
  exact h154
private theorem fact55 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ _ Shared01.fact245 Shared03.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic1 _ _ _ Shared01.fact291 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty TopologyByExample.CombSpace := by
  have h162 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h162
private theorem fact58 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h161 : Nonempty (sp7) := condition4
  have _h163 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic98 _ _ _ Shared03.fact25 («conditional_rule.product-locally-connected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact59 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic113 _ _ _ Shared01.fact314 Shared03.fact28 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact60 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact61 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h170 : Nonempty (sp7) := condition4
  have _h171 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic98 _ _ _ Shared03.fact41 («conditional_rule.product-totally-path-disconnected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact62 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h174 : Nonempty (sp7) := condition4
  have _h175 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic98 _ _ _ Shared03.fact36 («conditional_rule.product-totally-disconnected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact63 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h178 : Nonempty (sp7) := condition4
  have _h179 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic98 _ _ _ Shared03.fact42 («conditional_rule.product-totally-separated» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact64 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h182 : Nonempty (sp7) := condition4
  have _h183 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic98 _ _ _ Shared03.fact44 («conditional_rule.product-zero-dimensional» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact65 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h186 : Nonempty (sp7) := condition4
  have _h187 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic98 _ _ _ Shared03.fact39 («conditional_rule.product-scattered» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact66 : ¬(DiscreteTopology (sp2)) :=
  have _h190 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic61 _ _ Shared01.fact263 («conditional_rule.product-discrete-first-factor» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact67 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h193 : Nonempty (sp7) := condition4
  have _h194 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic116 _ _ _ Shared03.fact37 («conditional_rule.product-punctiform-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact68 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h197 : Nonempty (sp7) := condition4
  have _h198 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact234 Shared01.fact319 Shared01.fact270 Shared03.fact36 («conditional_rule.product-cds-polish-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact69 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact70 : ContractibleSpace (sp7) :=
  propLogic80 _ _ _ Shared01.fact284 fact69 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact71 : ContractibleSpace (sp2) :=
  propLogic99 _ _ _ fact70 Shared03.fact12 («conditional_rule.product-contractible» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact72 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic114 _ _ _ Shared01.fact266 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact73 : ¬(CompactSpace (sp2)) :=
  have _h207 : Nonempty (sp7) := condition4
  have _h208 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic100 _ _ _ Shared01.fact239 («conditional_rule.product-compact» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(LocallyCompactSpace (sp2)) :=
  have _h211 : Nonempty (sp7) := condition4
  have _h212 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic114 _ _ _ Shared01.fact272 («conditional_rule.product-locally-compact-factors» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact75 : SigmaCompactSpace (sp2) :=
  propLogic1 _ _ _ Shared01.fact313 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact76 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic111 _ _ _ Shared01.fact287 Shared03.fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic98 _ _ _ Shared03.fact29 («conditional_rule.product-has-isolated-point» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact78 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h222 : Nonempty (sp7) := condition4
  have _h223 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic100 _ _ _ Shared01.fact330 («conditional_rule.product-weakly-locally-compact» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic117 _ _ _ fact78 fact76 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact80 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact81 : SecondCountableTopology (sp2) :=
  propLogic1 _ _ _ Shared01.fact308 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact82 : T2Space (sp2) :=
  propLogic1 _ _ _ Shared01.fact320 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact83 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic93 _ _ _ _ _ fact75 fact81 fact82 fact74 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact84 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact85 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h237 : Nonempty (sp7) := condition4
  have _h238 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic116 _ _ _ Shared03.fact38 («conditional_rule.product-rigid-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h241 : Nonempty (sp7) := condition4
  have _h242 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic223 _ _ _ _ _ Shared03.fact1 Shared03.fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h245 : Nonempty (sp7) := condition4
  have _h246 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic113 _ _ _ Shared01.fact325 Shared03.fact41 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h249 : Nonempty (sp7) := condition4
  have _h250 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic114 _ _ _ Shared01.fact259 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact89 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h253 : Nonempty (sp7) := condition4
  have _h254 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic114 _ _ _ Shared01.fact264 («conditional_rule.product-finite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact90 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h257 : Nonempty (sp7) := condition4
  have _h258 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic114 _ _ _ Shared01.fact254 («conditional_rule.product-countable-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h261 : Nonempty (sp7) := condition4
  have _h262 : Nonempty TopologyByExample.CombSpace := condition57
  propLogic114 _ _ _ Shared01.fact329 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact92 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic1 _ _ _ Shared01.fact233 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact93 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic1 _ _ _ Shared01.fact311 Shared03.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact94 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic137 _ _ _ Shared00.fact146 Shared03.fact430 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact95 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact94 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact96 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  have _h273 : Nonempty (ℕ → unitInterval) := condition2
  have _h274 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic64 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact282 Shared01.fact316 Shared03.fact424 Shared02.fact182 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact97 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic117 _ _ _ Shared01.fact330 Shared01.fact287 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp7)) (h2 := h2))
private theorem fact98 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact99 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic93 _ _ _ _ _ Shared01.fact313 Shared01.fact308 Shared01.fact320 Shared01.fact272 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp7)))
private theorem fact100 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact101 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h285 : Nonempty (ℕ → unitInterval) := condition2
  have _h286 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic148 _ _ _ _ _ Shared00.fact97 Shared00.fact122 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition102 : Nonempty ℕ := by
  have h290 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h290
  have h289 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h290
    exact (inferInstance))
  exact h289
private theorem fact103 : ¬(PreconnectedSpace (sp9)) :=
  have _h291 : Nonempty ℕ := condition102
  have _h292 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic65 _ _ _ Shared02.fact10 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact104 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h295 : Nonempty ℕ := condition102
  have _h296 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic65 _ _ _ Shared02.fact11 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact105 : LocallyConnectedSpace (sp9) :=
  propLogic55 _ _ _ Shared02.fact26 Shared03.fact440 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact106 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic137 _ _ _ Shared02.fact9 Shared03.fact430 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact107 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact106 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact108 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h305 : Nonempty ℕ := condition102
  have _h306 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic68 _ _ _ Shared02.fact176 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact109 : ¬(TotallyDisconnectedSpace (sp9)) :=
  have _h309 : Nonempty ℕ := condition102
  have _h310 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic68 _ _ _ Shared02.fact182 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact110 : ¬(TotallySeparatedSpace (sp9)) :=
  have _h313 : Nonempty ℕ := condition102
  have _h314 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic68 _ _ _ Shared02.fact183 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h317 : Nonempty ℕ := condition102
  have _h318 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic68 _ _ _ Shared02.fact185 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact112 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  have _h321 : Nonempty ℕ := condition102
  have _h322 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic68 _ _ _ Shared02.fact179 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact113 : ¬(DiscreteTopology (sp9)) :=
  have _h325 : Nonempty ℕ := condition102
  propLogic61 _ _ Shared02.fact159 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact114 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  have _h328 : Nonempty ℕ := condition102
  have _h329 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic62 _ _ _ Shared02.fact177 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact115 : SigmaCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared02.fact41 Shared03.fact385 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact116 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ Shared03.fact390 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact117 : RegularSpace (sp9) :=
  propLogic55 _ _ _ Shared02.fact35 fact116 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact118 : T1Space (sp9) :=
  propLogic55 _ _ _ Shared02.fact42 Shared03.fact427 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact119 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  have _h341 : Nonempty ℕ := condition102
  have _h342 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic62 _ _ _ Shared02.fact158 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact120 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic92 _ _ _ _ _ fact115 fact117 fact118 fact119 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp9)))
private theorem fact121 : ¬(ContractibleSpace (sp9)) :=
  propLogic65 _ _ _ Shared02.fact12 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact122 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic78 _ _ _ Shared02.fact20 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact123 : ¬(CompactSpace (sp9)) :=
  have _h350 : Nonempty ℕ := condition102
  have _h351 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic65 _ _ _ Shared02.fact5 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact124 : ¬(LocallyCompactSpace (sp9)) :=
  have _h354 : Nonempty ℕ := condition102
  have _h355 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic62 _ _ _ Shared03.fact399 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact125 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic76 _ _ _ Shared02.fact29 Shared02.fact175 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact126 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic68 _ _ _ Shared03.fact431 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact128 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h362 : Nonempty ℕ := condition102
  have _h363 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic167 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact33 Shared03.fact426 fact127 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact129 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact130 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h368 : Nonempty ℕ := condition102
  have _h369 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic58 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact33 Shared02.fact38 Shared03.fact426 Shared03.fact393 fact127 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact132 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h374 : Nonempty ℕ := condition102
  have _h375 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic78 _ _ _ Shared02.fact36 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact133 : SecondCountableTopology (sp9) :=
  propLogic55 _ _ _ Shared02.fact37 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact134 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  have _h381 : Nonempty ℕ := condition102
  have _h382 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic62 _ _ _ Shared02.fact160 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h384 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h377 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact133 fact134 h384
  exact h377
private theorem fact136 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic181 _ _ _ _ _ _ _ _ Shared02.fact0 Shared02.fact161 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact137 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic55 _ _ _ Shared02.fact16 Shared02.fact157 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact138 : CompletelyNormalSpace (sp9) :=
  have _h391 : Nonempty ℕ := condition102
  propLogic69 _ _ _ Shared02.fact0 Shared02.fact153 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact139 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic12 _ _ _ _ fact133 fact138 fact137 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp9)))
private theorem fact140 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic55 _ _ _ Shared02.fact6 Shared03.fact382 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact141 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic55 _ _ _ Shared02.fact38 Shared03.fact392 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact142 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ _ Shared03.fact438 Shared02.fact159 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact143 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ Shared02.fact163 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact144 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact145 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h407 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h406 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic240 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared03.fact426 Shared03.fact392 Shared02.fact160 h407
  exact h406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition147 : Nonempty (ℕ → Bool) := by
  have h410 : Nonempty (ℕ → Bool) := inferInstance
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition148 : Nonempty TopologyByExample.MetricFan := by
  have h412 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := by
  have h411 : Nonempty (ℕ → Bool) := condition147
  let : Nonempty (ℕ → Bool) := h411
  have h413 : Nonempty TopologyByExample.MetricFan := condition148
  let : Nonempty TopologyByExample.MetricFan := h413
  have h409 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  exact h409
private theorem fact150 : ¬(PreconnectedSpace (sp1)) :=
  have _h414 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition149
  have _h415 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic96 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact151 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h418 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition149
  have _h419 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact152 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact214 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact153 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact154 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic98 _ _ _ Shared01.fact357 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact155 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact156 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic99 _ _ _ Shared01.fact225 Shared01.fact368 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact157 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact364 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact158 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact371 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact373 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact160 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact218 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact161 : ¬(DiscreteTopology (sp1)) :=
  propLogic100 _ _ _ Shared01.fact211 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact162 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic98 _ _ _ Shared01.fact365 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact163 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact164 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact150 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact165 : ¬(CompactSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact184 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact166 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact202 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact167 : SigmaCompactSpace (sp1) :=
  propLogic99 _ _ _ Shared01.fact195 Shared01.fact362 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact168 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact216 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact169 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic111 _ _ _ Shared01.fact213 Shared01.fact359 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h459 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h459
private theorem fact171 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h458 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition149
  have _h460 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition170
  propLogic208 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact223 Shared01.fact345 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact172 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact173 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h465 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition149
  have _h466 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition170
  propLogic209 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact220 Shared01.fact347 Shared01.fact223 Shared01.fact345 Shared01.fact203 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact174 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact175 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic114 _ _ _ Shared01.fact217 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact176 : SecondCountableTopology (sp1) :=
  propLogic99 _ _ _ Shared01.fact198 Shared01.fact346 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact177 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic98 _ _ _ Shared01.fact355 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h477 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h472 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact176 fact177 h477
  exact h472
private theorem fact179 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic99 _ _ _ Shared01.fact210 Shared01.fact351 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact180 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic99 _ _ _ Shared01.fact212 Shared01.fact352 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact181 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic99 _ _ _ Shared01.fact206 Shared01.fact353 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact182 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic99 _ _ _ Shared01.fact226 Shared01.fact372 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic99 _ _ _ Shared01.fact189 Shared01.fact342 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact184 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic99 _ _ _ Shared01.fact220 Shared01.fact347 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition185 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h492 : Nonempty (ℕ → Bool) := condition147
  let : Nonempty (ℕ → Bool) := h492
  have h493 : Nonempty ℕ := condition102
  let : Nonempty ℕ := h493
  have h491 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h491
private theorem fact186 : ¬(PreconnectedSpace (sp5)) :=
  have _h494 : Nonempty ((ℕ → Bool) × (ℕ)) := condition185
  have _h495 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic96 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact187 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h498 : Nonempty ((ℕ → Bool) × (ℕ)) := condition185
  have _h499 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact188 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic100 _ _ _ Shared00.fact394 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact189 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact190 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic98 _ _ _ Shared01.fact357 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact191 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact192 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic99 _ _ _ Shared00.fact416 Shared01.fact368 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact193 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic98 _ _ _ Shared01.fact364 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact194 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic98 _ _ _ Shared01.fact371 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic98 _ _ _ Shared01.fact373 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic100 _ _ _ Shared00.fact403 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact197 : ¬(DiscreteTopology (sp5)) :=
  propLogic100 _ _ _ Shared00.fact388 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact198 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic98 _ _ _ Shared01.fact365 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact199 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact200 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact186 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact201 : ¬(CompactSpace (sp5)) :=
  propLogic100 _ _ _ Shared00.fact375 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact202 : LocallyCompactSpace (sp5) :=
  propLogic99 _ _ _ Shared00.fact393 Shared01.fact348 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact203 : SigmaCompactSpace (sp5) :=
  propLogic99 _ _ _ Shared00.fact407 Shared01.fact362 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact204 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic100 _ _ _ Shared00.fact400 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic111 _ _ _ Shared00.fact390 Shared01.fact359 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact206 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h538 : Nonempty ((ℕ → Bool) × (ℕ)) := condition185
  have _h539 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition170
  propLogic208 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact410 Shared01.fact345 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact207 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact208 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h544 : Nonempty ((ℕ → Bool) × (ℕ)) := condition185
  have _h545 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition170
  propLogic227 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact405 Shared01.fact347 Shared00.fact410 Shared01.fact345 Shared01.fact350 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact209 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact210 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic114 _ _ _ Shared00.fact402 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact211 : SecondCountableTopology (sp5) :=
  propLogic99 _ _ _ Shared00.fact404 Shared01.fact346 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact212 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic98 _ _ _ Shared01.fact355 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h556 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h551 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact211 fact212 h556
  exact h551
private theorem fact214 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic99 _ _ _ Shared00.fact387 Shared01.fact351 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic99 _ _ _ Shared00.fact389 Shared01.fact352 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact216 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic99 _ _ _ Shared00.fact383 Shared01.fact353 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact217 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic99 _ _ _ Shared00.fact417 Shared01.fact372 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact218 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic99 _ _ _ Shared00.fact377 Shared01.fact342 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact219 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic99 _ _ _ Shared00.fact405 Shared01.fact347 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact220 : ¬(PreconnectedSpace (sp3)) :=
  have _h570 : Nonempty TopologyByExample.MetricFan := condition148
  have _h571 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h574 : Nonempty TopologyByExample.MetricFan := condition148
  have _h575 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact222 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic100 _ _ _ Shared03.fact107 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact223 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact220 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact224 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic98 _ _ _ Shared01.fact357 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact225 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact226 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic99 _ _ _ Shared03.fact118 Shared01.fact368 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic98 _ _ _ Shared01.fact364 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact228 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic98 _ _ _ Shared01.fact371 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic98 _ _ _ Shared01.fact373 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic98 _ _ _ Shared01.fact370 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : ¬(DiscreteTopology (sp3)) :=
  propLogic100 _ _ _ Shared03.fact102 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic98 _ _ _ Shared01.fact365 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact234 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact220 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact235 : ¬(CompactSpace (sp3)) :=
  propLogic100 _ _ _ Shared03.fact92 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic100 _ _ _ Shared03.fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : SigmaCompactSpace (sp3) :=
  propLogic99 _ _ _ Shared03.fact113 Shared01.fact362 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic100 _ _ _ Shared03.fact108 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact239 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic164 _ _ _ Shared03.fact106 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h614 : Nonempty TopologyByExample.MetricFan := condition148
  have _h615 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition170
  propLogic208 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact117 Shared01.fact345 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact242 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic191 _ _ _ _ _ _ _ Shared03.fact111 Shared01.fact346 Shared03.fact93 Shared03.fact102 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact243 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact241 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact244 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic114 _ _ _ Shared03.fact110 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : SecondCountableTopology (sp3) :=
  propLogic99 _ _ _ Shared03.fact111 Shared01.fact346 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic98 _ _ _ Shared01.fact355 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h630 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h625 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact245 fact246 h630
  exact h625
private theorem fact248 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic99 _ _ _ Shared03.fact101 Shared01.fact351 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic99 _ _ _ Shared03.fact103 Shared01.fact352 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact250 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic99 _ _ _ Shared03.fact99 Shared01.fact353 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact251 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic99 _ _ _ Shared03.fact119 Shared01.fact372 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic99 _ _ _ Shared03.fact95 Shared01.fact342 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic99 _ _ _ Shared03.fact112 Shared01.fact347 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition254 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h645 : Nonempty ℕ := condition102
  let : Nonempty ℕ := h645
  have h644 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h644
private theorem fact255 : ¬(PreconnectedSpace (sp4)) :=
  have _h646 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition254
  have _h647 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic96 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h650 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition254
  have _h651 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact349 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact258 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact259 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic98 _ _ _ Shared01.fact357 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact261 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic99 _ _ _ Shared01.fact444 Shared01.fact368 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact262 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact364 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact263 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact371 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact373 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact265 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact370 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact266 : ¬(DiscreteTopology (sp4)) :=
  propLogic98 _ _ _ Shared01.fact354 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact365 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact269 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact255 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact270 : ¬(CompactSpace (sp4)) :=
  propLogic100 _ _ _ Shared01.fact398 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : LocallyCompactSpace (sp4) :=
  propLogic99 _ _ _ Shared01.fact426 Shared01.fact348 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact272 : SigmaCompactSpace (sp4) :=
  propLogic99 _ _ _ Shared01.fact439 Shared01.fact362 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact273 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared01.fact363 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact274 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic164 _ _ _ Shared01.fact424 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact275 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h690 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition254
  have _h691 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition170
  propLogic208 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact441 Shared01.fact345 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact276 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact277 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic191 _ _ _ _ _ _ _ Shared01.fact435 Shared01.fact346 Shared01.fact434 Shared01.fact416 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact278 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact276 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact279 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic116 _ _ _ Shared01.fact367 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact280 : SecondCountableTopology (sp4) :=
  propLogic99 _ _ _ Shared01.fact435 Shared01.fact346 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic98 _ _ _ Shared01.fact355 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h706 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h701 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact280 fact281 h706
  exact h701
private theorem fact283 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic99 _ _ _ Shared01.fact414 Shared01.fact351 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact284 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic99 _ _ _ Shared01.fact420 Shared01.fact352 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact285 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic99 _ _ _ Shared01.fact411 Shared01.fact353 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact286 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic99 _ _ _ Shared01.fact453 Shared01.fact372 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact287 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic99 _ _ _ Shared01.fact408 Shared01.fact342 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic99 _ _ _ Shared01.fact437 Shared01.fact347 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : T1Space (sp6) :=
  propLogic99 _ _ _ Shared01.fact428 Shared01.fact369 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact290 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic164 _ _ _ Shared00.fact186 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : ¬(DiscreteTopology (sp6)) :=
  propLogic100 _ _ _ Shared01.fact415 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact292 : ¬(Subsingleton (sp6)) :=
  propLogic7 _ _ fact291 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp6)))
private theorem fact293 : ¬(PreconnectedSpace (sp6)) :=
  propLogic213 _ _ _ _ fact289 fact290 fact292 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp6)))
private theorem fact294 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact443 Shared01.fact368 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  propLogic105 _ _ _ fact294 fact292 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp6)))
private theorem fact296 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic100 _ _ _ Shared01.fact430 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact297 : CompactSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact405 Shared01.fact335 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact298 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ _ Shared01.fact335 Shared01.fact361 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact299 : NormalSpace (sp6) :=
  propLogic99 _ _ _ Shared00.fact192 fact298 («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic107 _ _ Shared02.fact1 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact301 : ¬(TopologyByExample.ContainsBetaNat ℕ) :=
  propLogic241 _ _ Shared02.fact8 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ)))
private theorem fact302 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic61 _ _ fact301 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (ℕ)))
private theorem fact303 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic242 _ _ _ _ _ Shared01.fact405 Shared01.fact401 fact300 fact302 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem fact304 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogic7 _ _ fact303 (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (ℕ))))
private theorem fact305 : ¬(TopologyByExample.StronglyConnectedSpace (sp6)) :=
  propLogic114 _ _ _ fact304 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact306 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic198 _ _ _ _ fact297 fact299 fact305 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp6)))
private theorem fact307 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic98 _ _ _ Shared01.fact357 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact308 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact307 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact309 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic98 _ _ _ Shared01.fact364 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact310 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic98 _ _ _ Shared01.fact371 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic98 _ _ _ Shared01.fact373 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic98 _ _ _ Shared01.fact370 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact313 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic98 _ _ _ Shared01.fact365 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact314 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact315 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact293 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact316 : LocallyCompactSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact425 Shared01.fact348 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact317 : SigmaCompactSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact438 Shared01.fact362 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact318 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic100 _ _ _ Shared00.fact185 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact319 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact186 Shared01.fact354 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact320 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact321 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic191 _ _ _ _ _ _ _ Shared01.fact403 Shared01.fact346 Shared01.fact427 Shared01.fact415 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact323 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic114 _ _ _ Shared00.fact194 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact324 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic126 _ _ _ _ _ Shared01.fact405 Shared01.fact335 Shared01.fact360 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic98 _ _ _ Shared01.fact355 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact326 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact413 Shared01.fact351 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact327 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact419 Shared01.fact352 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact328 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact410 Shared01.fact353 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact452 Shared01.fact372 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact330 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact407 Shared01.fact342 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact331 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic99 _ _ _ Shared01.fact436 Shared01.fact347 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition332 : Nonempty ℝ := by
  have h806 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h806
private theorem fact333 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h807 : Nonempty ℝ := condition332
  have _h808 : Nonempty ℝ := condition332
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact334 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h811 : Nonempty ℝ := condition332
  have _h812 : Nonempty ℝ := condition332
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact335 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact336 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ)) :=
  propLogic16 _ _ _ Shared03.fact157 Shared03.fact161 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ ℝ)))
private theorem fact337 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic49 _ _ Shared02.fact218 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact338 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic49 _ _ Shared03.fact141 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact339 : ¬(ContractibleSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact340 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic7 _ _ fact333 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact341 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic49 _ _ Shared03.fact168 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact342 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic81 _ _ Shared02.fact210 Shared02.fact210 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact343 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic81 _ _ Shared02.fact222 Shared02.fact222 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact344 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact345 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact346 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact347 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic53 _ _ Shared02.fact217 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact348 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := TopologyByExample.PolishSpaces.puncturedOpenInterval_linearlyOrderable
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact0, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact27, fact28, fact31, fact32, fact33, fact34, fact36, fact37, fact38, fact39, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact0) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact41, fact42⟩, realises10⟩
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact43, fact44, Shared03.fact441, fact45, fact46, Shared03.fact459, Shared03.fact458, Shared03.fact462, Shared03.fact468, Shared03.fact451, Shared03.fact416, Shared03.fact449, Shared03.fact421, fact47, fact48, Shared03.fact376, Shared03.fact400, Shared03.fact386, fact49, Shared03.fact432, fact50, fact51, Shared03.fact401, fact52, fact53, fact54, Shared03.fact418, Shared03.fact412, Shared03.fact419, Shared03.fact407, Shared03.fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact43) (dec_false fact44) (dec_true Shared03.fact441) (dec_false fact45) (dec_false fact46) (dec_false Shared03.fact459) (dec_false Shared03.fact458) (dec_false Shared03.fact462) (dec_false Shared03.fact468) (dec_false Shared03.fact451) (dec_false Shared03.fact416) (dec_false Shared03.fact449) (dec_false Shared03.fact421) (dec_false fact47) (dec_false fact48) (dec_false Shared03.fact376) (dec_false Shared03.fact400) (dec_true Shared03.fact386) (dec_false fact49) (dec_false Shared03.fact432) (dec_false fact50) (dec_false fact51) (dec_false Shared03.fact401) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false Shared03.fact418) (dec_false Shared03.fact412) (dec_false Shared03.fact419) (dec_false Shared03.fact407) (dec_false Shared03.fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared03.fact383, Shared03.fact454⟩, realises12⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact55, fact56, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact79, fact80, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact55) (dec_true fact56) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact92, fact93⟩, realises14⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared01.fact245, Shared01.fact291, Shared01.fact279, fact94, fact95, Shared01.fact325, Shared01.fact324, Shared01.fact328, Shared01.fact334, Shared01.fact303, Shared01.fact263, Shared01.fact299, fact96, fact70, Shared01.fact266, Shared01.fact239, Shared01.fact272, Shared01.fact313, Shared01.fact287, Shared01.fact270, fact97, fact98, fact99, fact100, Shared01.fact301, fact101, fact35, Shared01.fact259, Shared01.fact264, Shared01.fact254, Shared01.fact329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared01.fact245) (dec_true Shared01.fact291) (dec_true Shared01.fact279) (dec_false fact94) (dec_false fact95) (dec_false Shared01.fact325) (dec_false Shared01.fact324) (dec_false Shared01.fact328) (dec_false Shared01.fact334) (dec_false Shared01.fact303) (dec_false Shared01.fact263) (dec_false Shared01.fact299) (dec_false fact96) (dec_true fact70) (dec_false Shared01.fact266) (dec_false Shared01.fact239) (dec_false Shared01.fact272) (dec_true Shared01.fact313) (dec_false Shared01.fact287) (dec_false Shared01.fact270) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false Shared01.fact301) (dec_false fact101) (dec_false fact35) (dec_false Shared01.fact259) (dec_false Shared01.fact264) (dec_false Shared01.fact254) (dec_false Shared01.fact329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared01.fact233, Shared01.fact311⟩, realises15⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact120, fact121, fact122, fact123, fact124, fact115, fact125, fact126, fact128, fact129, fact130, fact131, fact132, fact135, fact134, fact119, fact136, fact137, fact139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact115) (dec_false fact125) (dec_false fact126) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact135) (dec_false fact134) (dec_false fact119) (dec_true fact136) (dec_true fact137) (dec_true fact139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact140, fact141⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared03.fact426, Shared03.fact425, Shared03.fact440, fact142, fact143, Shared02.fact176, Shared02.fact182, Shared02.fact183, Shared02.fact185, Shared02.fact179, Shared02.fact159, Shared02.fact177, Shared02.fact163, fact69, Shared03.fact428, Shared03.fact375, Shared03.fact399, Shared03.fact385, Shared02.fact175, Shared03.fact431, fact127, fact144, Shared03.fact391, fact145, Shared02.fact178, fact146, Shared02.fact160, Shared02.fact158, Shared02.fact161, Shared02.fact157, Shared02.fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared03.fact426) (dec_true Shared03.fact425) (dec_true Shared03.fact440) (dec_false fact142) (dec_false fact143) (dec_false Shared02.fact176) (dec_false Shared02.fact182) (dec_false Shared02.fact183) (dec_false Shared02.fact185) (dec_false Shared02.fact179) (dec_false Shared02.fact159) (dec_false Shared02.fact177) (dec_false Shared02.fact163) (dec_true fact69) (dec_false Shared03.fact428) (dec_false Shared03.fact375) (dec_false Shared03.fact399) (dec_true Shared03.fact385) (dec_false Shared02.fact175) (dec_false Shared03.fact431) (dec_false fact127) (dec_false fact144) (dec_false Shared03.fact391) (dec_false fact145) (dec_false Shared02.fact178) (dec_false fact146) (dec_false Shared02.fact160) (dec_false Shared02.fact158) (dec_true Shared02.fact161) (dec_true Shared02.fact157) (dec_true Shared02.fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared03.fact382, Shared03.fact392⟩, realises73⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact150, fact151, fact152, fact153, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact154, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact171, fact172, fact173, fact174, fact175, fact178, fact177, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact154) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact178) (dec_false fact177) (dec_true fact179) (dec_true fact180) (dec_true fact181) (dec_true fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact183, fact184⟩, realises107⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact186, fact187, fact188, fact189, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact190, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact213, fact212, fact214, fact215, fact216, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact190) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact213) (dec_false fact212) (dec_true fact214) (dec_true fact215) (dec_true fact216) (dec_true fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact218, fact219⟩, realises112⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact220, fact221, fact222, fact223, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact224, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact247, fact246, fact248, fact249, fact250, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact224) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact247) (dec_false fact246) (dec_true fact248) (dec_true fact249) (dec_true fact250) (dec_true fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact252, fact253⟩, realises132⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact255, fact256, fact257, fact258, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact259, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact282, fact281, fact283, fact284, fact285, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact259) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact282) (dec_false fact281) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_true fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact287, fact288⟩, realises135⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact293, fact295, fact296, fact306, fact308, fact294, fact309, fact310, fact311, fact312, fact291, fact313, fact307, fact314, fact315, fact297, fact316, fact317, fact318, fact290, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false fact293) (dec_false fact295) (dec_false fact296) (dec_false fact306) (dec_false fact308) (dec_true fact294) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact291) (dec_false fact313) (dec_false fact307) (dec_false fact314) (dec_false fact315) (dec_true fact297) (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_true fact290) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_true fact327) (dec_true fact328) (dec_true fact329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact330, fact331⟩, realises139⟩
-- 0010000000001000110011110111111: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ))) ∧ (LocallyConnectedSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ))) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ)) ∧ (¬(ContractibleSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ))) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (LocallyCompactSpace (ℝ ⊕ ℝ)) ∧ (SigmaCompactSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ)) := ⟨fact333, fact334, Shared03.fact146, fact335, fact336, Shared03.fact161, Shared03.fact159, Shared03.fact163, Shared03.fact171, fact337, fact338, Shared03.fact150, Shared03.fact132, fact339, fact340, fact341, fact342, fact343, Shared03.fact148, Shared03.fact143, fact346, fact345, Shared03.fact122, fact344, fact347, fact348, Shared03.fact128, Shared03.fact127, Shared03.fact130, Shared03.fact125, Shared03.fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact333) (dec_false fact334) (dec_true Shared03.fact146) (dec_false fact335) (dec_false fact336) (dec_false Shared03.fact161) (dec_false Shared03.fact159) (dec_false Shared03.fact163) (dec_false Shared03.fact171) (dec_false fact337) (dec_false fact338) (dec_false Shared03.fact150) (dec_true Shared03.fact132) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_true fact343) (dec_false Shared03.fact148) (dec_false Shared03.fact143) (dec_true fact346) (dec_true fact345) (dec_true Shared03.fact122) (dec_true fact344) (dec_false fact347) (dec_true fact348) (dec_true Shared03.fact128) (dec_true Shared03.fact127) (dec_true Shared03.fact130) (dec_true Shared03.fact125) (dec_true Shared03.fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, ⟨Shared03.fact121, Shared03.fact153⟩, realises182⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
