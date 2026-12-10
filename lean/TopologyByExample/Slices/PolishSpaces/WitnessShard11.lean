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
import TopologyByExample.Operators.SmythPowerdomain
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
  propLogic9 _ _ _ Shared02.fact226 Shared02.fact326 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic70 _ _ _ Shared02.fact349 Shared02.fact347 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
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
  propLogic94 _ _ _ fact1 («conditional_rule.product-path-connected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h16 : Nonempty (sp7) := condition4
  have _h17 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic94 _ _ _ Shared02.fact330 («conditional_rule.product-locally-connected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic115 _ _ _ Shared02.fact295 Shared02.fact347 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact9 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h24 : Nonempty (sp7) := condition4
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic92 _ _ _ Shared02.fact306 («conditional_rule.product-totally-path-disconnected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h28 : Nonempty (sp7) := condition4
  have _h29 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic92 _ _ _ Shared02.fact305 («conditional_rule.product-totally-disconnected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h32 : Nonempty (sp7) := condition4
  have _h33 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic92 _ _ _ Shared02.fact309 («conditional_rule.product-totally-separated» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h36 : Nonempty (sp7) := condition4
  have _h37 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic92 _ _ _ Shared02.fact315 («conditional_rule.product-zero-dimensional» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h40 : Nonempty (sp7) := condition4
  have _h41 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic92 _ _ _ Shared02.fact284 («conditional_rule.product-scattered» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(DiscreteTopology (sp0)) :=
  have _h44 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic40 _ _ Shared02.fact244 («conditional_rule.product-discrete-first-factor» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact16 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h47 : Nonempty (sp7) := condition4
  have _h48 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact280 («conditional_rule.product-punctiform-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h51 : Nonempty (sp7) := condition4
  have _h52 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact215 Shared02.fact300 Shared02.fact251 Shared02.fact345 («conditional_rule.product-cds-polish-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact18 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact19 : ¬(ContractibleSpace (sp0)) :=
  propLogic94 _ _ _ fact18 («conditional_rule.product-contractible» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic116 _ _ _ Shared02.fact247 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(CompactSpace (sp0)) :=
  have _h61 : Nonempty (sp7) := condition4
  have _h62 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic92 _ _ _ Shared02.fact220 («conditional_rule.product-compact» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(LocallyCompactSpace (sp0)) :=
  have _h65 : Nonempty (sp7) := condition4
  have _h66 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact253 («conditional_rule.product-locally-compact-factors» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : SigmaCompactSpace (sp0) :=
  propLogic9 _ _ _ Shared02.fact294 Shared02.fact343 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic93 _ _ _ Shared02.fact268 Shared02.fact344 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic92 _ _ _ Shared02.fact251 («conditional_rule.product-has-isolated-point» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h76 : Nonempty (sp7) := condition4
  have _h77 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic92 _ _ _ Shared02.fact311 («conditional_rule.product-weakly-locally-compact» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact27 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic119 _ _ _ fact26 fact24 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact29 : SecondCountableTopology (sp0) :=
  propLogic9 _ _ _ Shared02.fact289 Shared02.fact327 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : T2Space (sp0) :=
  propLogic9 _ _ _ Shared02.fact301 Shared02.fact342 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic50 _ _ _ _ _ fact23 fact29 fact30 fact22 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact32 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact33 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h91 : Nonempty (sp7) := condition4
  have _h92 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact282 («conditional_rule.product-rigid-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact34 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h95 : Nonempty (sp7) := condition4
  have _h96 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic215 _ _ _ _ _ Shared02.fact316 Shared02.fact341 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact35 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h100 : Nonempty (ℕ → unitInterval) := condition2
  have _h101 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic139 _ _ _ Shared02.fact278 Shared03.fact219 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact36 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h103 : Nonempty (sp7) := condition4
  have _h104 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ fact35 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h107 : Nonempty (sp7) := condition4
  have _h108 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact240 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h111 : Nonempty (sp7) := condition4
  have _h112 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact245 («conditional_rule.product-finite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h115 : Nonempty (sp7) := condition4
  have _h116 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact235 («conditional_rule.product-countable-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h119 : Nonempty (sp7) := condition4
  have _h120 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic116 _ _ _ Shared02.fact310 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact41 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic9 _ _ _ Shared02.fact214 Shared02.fact323 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic9 _ _ _ Shared02.fact292 Shared02.fact328 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : ¬(PreconnectedSpace (sp8)) :=
  have _h127 : Nonempty (ℕ → unitInterval) := condition2
  have _h128 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact44 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h131 : Nonempty (ℕ → unitInterval) := condition2
  have _h132 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact45 : LocallyConnectedSpace (sp8) :=
  propLogic57 _ _ _ Shared02.fact256 Shared03.fact216 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact46 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact47 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic44 _ _ _ Shared01.fact107 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact48 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact49 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact278 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact50 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact304 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact51 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact308 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact52 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact314 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact53 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact283 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact54 : ¬(DiscreteTopology (sp8)) :=
  propLogic44 _ _ _ Shared02.fact243 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact55 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact279 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact56 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact57 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact58 : ¬(CompactSpace (sp8)) :=
  propLogic48 _ _ _ Shared03.fact190 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact59 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic48 _ _ _ Shared03.fact214 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact60 : SigmaCompactSpace (sp8) :=
  propLogic57 _ _ _ Shared02.fact264 Shared03.fact211 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact61 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact266 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact62 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic53 _ _ _ Shared02.fact250 Shared03.fact209 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact63 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h171 : Nonempty (ℕ → unitInterval) := condition2
  have _h172 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic234 _ _ _ _ _ Shared01.fact112 Shared03.fact214 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact64 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact65 : SecondCountableTopology (sp8) :=
  propLogic57 _ _ _ Shared02.fact229 Shared03.fact224 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact66 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic48 _ _ _ Shared03.fact218 («conditional_rule.sum-open-orbits» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact67 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic70 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp8)))
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact64 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact69 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact281 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact70 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic44 _ _ _ Shared01.fact106 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h189 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h186 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact65 fact70 h189
  exact h186
private theorem fact72 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact239 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact73 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact238 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact74 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact234 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact75 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic44 _ _ _ Shared02.fact233 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic57 _ _ _ Shared02.fact212 Shared03.fact191 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact77 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic57 _ _ _ Shared02.fact291 Shared03.fact223 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact78 : PreconnectedSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact226 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact272 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty TopologyByExample.CombSpace := by
  have h208 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h208
private theorem fact81 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h207 : Nonempty (sp7) := condition4
  have _h209 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic94 _ _ _ Shared01.fact25 («conditional_rule.product-locally-connected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact82 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic115 _ _ _ Shared02.fact295 Shared01.fact28 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact83 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact84 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h216 : Nonempty (sp7) := condition4
  have _h217 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic94 _ _ _ Shared01.fact41 («conditional_rule.product-totally-path-disconnected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h220 : Nonempty (sp7) := condition4
  have _h221 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic94 _ _ _ Shared01.fact36 («conditional_rule.product-totally-disconnected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h224 : Nonempty (sp7) := condition4
  have _h225 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic94 _ _ _ Shared01.fact42 («conditional_rule.product-totally-separated» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h228 : Nonempty (sp7) := condition4
  have _h229 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic94 _ _ _ Shared01.fact44 («conditional_rule.product-zero-dimensional» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h232 : Nonempty (sp7) := condition4
  have _h233 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic94 _ _ _ Shared01.fact39 («conditional_rule.product-scattered» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact89 : ¬(DiscreteTopology (sp2)) :=
  have _h236 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic40 _ _ Shared02.fact244 («conditional_rule.product-discrete-first-factor» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact90 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h239 : Nonempty (sp7) := condition4
  have _h240 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic118 _ _ _ Shared01.fact37 («conditional_rule.product-punctiform-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h243 : Nonempty (sp7) := condition4
  have _h244 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact215 Shared02.fact300 Shared02.fact251 Shared01.fact36 («conditional_rule.product-cds-polish-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact92 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact93 : ContractibleSpace (sp7) :=
  propLogic57 _ _ _ Shared02.fact265 fact92 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact94 : ContractibleSpace (sp2) :=
  propLogic91 _ _ _ fact93 Shared01.fact12 («conditional_rule.product-contractible» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact95 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic116 _ _ _ Shared02.fact247 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : ¬(CompactSpace (sp2)) :=
  have _h253 : Nonempty (sp7) := condition4
  have _h254 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic92 _ _ _ Shared02.fact220 («conditional_rule.product-compact» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact97 : ¬(LocallyCompactSpace (sp2)) :=
  have _h257 : Nonempty (sp7) := condition4
  have _h258 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic116 _ _ _ Shared02.fact253 («conditional_rule.product-locally-compact-factors» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact98 : SigmaCompactSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact294 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic93 _ _ _ Shared02.fact268 Shared01.fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic94 _ _ _ Shared01.fact29 («conditional_rule.product-has-isolated-point» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact101 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h268 : Nonempty (sp7) := condition4
  have _h269 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic92 _ _ _ Shared02.fact311 («conditional_rule.product-weakly-locally-compact» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact102 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic119 _ _ _ fact101 fact99 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact103 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact102 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact104 : SecondCountableTopology (sp2) :=
  propLogic9 _ _ _ Shared02.fact289 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : T2Space (sp2) :=
  propLogic9 _ _ _ Shared02.fact301 Shared01.fact19 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic50 _ _ _ _ _ fact98 fact104 fact105 fact97 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h283 : Nonempty (sp7) := condition4
  have _h284 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic118 _ _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h287 : Nonempty (sp7) := condition4
  have _h288 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic215 _ _ _ _ _ Shared01.fact1 Shared01.fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact110 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h291 : Nonempty (sp7) := condition4
  have _h292 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic115 _ _ _ Shared02.fact306 Shared01.fact41 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact111 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h295 : Nonempty (sp7) := condition4
  have _h296 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic116 _ _ _ Shared02.fact240 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact112 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h299 : Nonempty (sp7) := condition4
  have _h300 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic116 _ _ _ Shared02.fact245 («conditional_rule.product-finite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact113 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h303 : Nonempty (sp7) := condition4
  have _h304 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic116 _ _ _ Shared02.fact235 («conditional_rule.product-countable-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact114 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h307 : Nonempty (sp7) := condition4
  have _h308 : Nonempty TopologyByExample.CombSpace := condition80
  propLogic116 _ _ _ Shared02.fact310 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact115 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact214 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact116 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic9 _ _ _ Shared02.fact292 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact117 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic139 _ _ _ Shared01.fact134 Shared03.fact208 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact118 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact117 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact119 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  have _h319 : Nonempty (ℕ → unitInterval) := condition2
  have _h320 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic43 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact263 Shared02.fact297 Shared02.fact250 Shared03.fact225 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic119 _ _ _ Shared02.fact311 Shared02.fact268 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp7)) (h2 := h2))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic50 _ _ _ _ _ Shared02.fact294 Shared02.fact289 Shared02.fact301 Shared02.fact253 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp7)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact124 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h331 : Nonempty (ℕ → unitInterval) := condition2
  have _h332 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic151 _ _ _ _ _ Shared01.fact85 Shared01.fact110 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition125 : Nonempty (sp8) := by
  have h336 : Nonempty (ℕ → unitInterval) := condition2
  let : Nonempty (ℕ → unitInterval) := h336
  have h335 : Nonempty (sp8) := inferInstance
  exact h335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty Bool := by
  have h339 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h339
  have h338 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h339
    exact (inferInstance))
  exact h338
private theorem fact127 : ¬(PreconnectedSpace (sp5)) :=
  have _h337 : Nonempty (sp8) := condition125
  have _h340 : Nonempty Bool := condition126
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (sp8)) (Y := (Bool)))
private theorem fact128 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h343 : Nonempty (sp8) := condition125
  have _h344 : Nonempty Bool := condition126
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (sp8)) (Y := (Bool)))
private theorem fact129 : LocallyConnectedSpace (sp5) :=
  propLogic91 _ _ _ fact45 Shared03.fact61 («conditional_rule.sum-locally-connected» (X := (sp8)) (Y := (Bool)))
private theorem fact130 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact131 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic92 _ _ _ fact47 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp8)) (Y := (Bool)))
private theorem fact132 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact131 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact133 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic92 _ _ _ fact49 («conditional_rule.sum-totally-path-disconnected» (X := (sp8)) (Y := (Bool)))
private theorem fact134 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic92 _ _ _ fact50 («conditional_rule.sum-totally-disconnected» (X := (sp8)) (Y := (Bool)))
private theorem fact135 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic92 _ _ _ fact51 («conditional_rule.sum-totally-separated» (X := (sp8)) (Y := (Bool)))
private theorem fact136 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic92 _ _ _ fact52 («conditional_rule.sum-zero-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact137 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic92 _ _ _ fact53 («conditional_rule.sum-scattered» (X := (sp8)) (Y := (Bool)))
private theorem fact138 : ¬(DiscreteTopology (sp5)) :=
  propLogic92 _ _ _ fact54 («conditional_rule.sum-discrete» (X := (sp8)) (Y := (Bool)))
private theorem fact139 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic92 _ _ _ fact55 («conditional_rule.sum-punctiform» (X := (sp8)) (Y := (Bool)))
private theorem fact140 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact141 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact142 : ¬(CompactSpace (sp5)) :=
  propLogic92 _ _ _ fact58 («conditional_rule.sum-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact143 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic92 _ _ _ fact59 («conditional_rule.sum-locally-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact144 : SigmaCompactSpace (sp5) :=
  propLogic91 _ _ _ fact60 Shared03.fact70 («conditional_rule.sum-sigma-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact145 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic94 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact146 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic102 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp8)) (Y := (Bool)))
private theorem fact147 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h383 : Nonempty (sp8) := condition125
  have _h384 : Nonempty Bool := condition126
  propLogic161 _ _ _ _ _ fact50 Shared03.fact64 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp8)) (Y := (Bool)))
private theorem fact148 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact149 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic164 _ _ _ _ _ _ _ _ _ _ fact77 Shared03.fact69 fact62 Shared03.fact40 fact67 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp8)) (Y := (Bool)))
private theorem fact150 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact151 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic118 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (sp8)) (Y := (Bool)))
private theorem fact152 : SecondCountableTopology (sp5) :=
  propLogic91 _ _ _ fact65 Shared03.fact68 («conditional_rule.sum-second-countable» (X := (sp8)) (Y := (Bool)))
private theorem fact153 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic92 _ _ _ fact70 («conditional_rule.sum-embeddable-in-real-line» (X := (sp8)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h399 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h394 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact152 fact153 h399
  exact h394
private theorem fact155 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic92 _ _ _ fact72 («conditional_rule.sum-dim-at-most-one» (X := (sp8)) (Y := (Bool)))
private theorem fact156 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic92 _ _ _ fact73 («conditional_rule.sum-finite-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact157 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic92 _ _ _ fact74 («conditional_rule.sum-countable-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact158 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic92 _ _ _ fact75 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact159 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic91 _ _ _ fact76 Shared03.fact41 («conditional_rule.sum-completely-metrizable» (X := (sp8)) (Y := (Bool)))
private theorem fact160 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic91 _ _ _ fact77 Shared03.fact69 («conditional_rule.sum-separable» (X := (sp8)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty ℕ := by
  have h414 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h414
  have h413 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h414
    exact (inferInstance))
  exact h413
private theorem fact162 : ¬(PreconnectedSpace (sp9)) :=
  have _h415 : Nonempty ℕ := condition161
  have _h416 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic44 _ _ _ Shared02.fact78 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact163 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h419 : Nonempty ℕ := condition161
  have _h420 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic44 _ _ _ Shared02.fact79 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact164 : LocallyConnectedSpace (sp9) :=
  propLogic34 _ _ _ Shared03.fact157 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact165 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic139 _ _ _ Shared02.fact77 Shared03.fact208 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact165 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact167 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h429 : Nonempty ℕ := condition161
  have _h430 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic48 _ _ _ Shared03.fact219 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : ¬(TotallyDisconnectedSpace (sp9)) :=
  have _h433 : Nonempty ℕ := condition161
  have _h434 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic48 _ _ _ Shared03.fact225 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : ¬(TotallySeparatedSpace (sp9)) :=
  have _h437 : Nonempty ℕ := condition161
  have _h438 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic48 _ _ _ Shared03.fact226 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h441 : Nonempty ℕ := condition161
  have _h442 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic48 _ _ _ Shared03.fact228 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact171 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  have _h445 : Nonempty ℕ := condition161
  have _h446 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic48 _ _ _ Shared03.fact222 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact172 : ¬(DiscreteTopology (sp9)) :=
  have _h449 : Nonempty ℕ := condition161
  propLogic40 _ _ Shared03.fact200 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  have _h452 : Nonempty ℕ := condition161
  have _h453 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic41 _ _ _ Shared03.fact220 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : SigmaCompactSpace (sp9) :=
  propLogic34 _ _ _ Shared03.fact178 Shared03.fact211 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact175 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ Shared03.fact192 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact176 : RegularSpace (sp9) :=
  propLogic34 _ _ _ Shared02.fact102 fact175 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : T1Space (sp9) :=
  propLogic34 _ _ _ Shared03.fact109 Shared03.fact206 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  have _h465 : Nonempty ℕ := condition161
  have _h466 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic41 _ _ _ Shared03.fact199 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic81 _ _ _ _ _ fact174 fact176 fact177 fact178 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp9)))
private theorem fact180 : ¬(ContractibleSpace (sp9)) :=
  propLogic44 _ _ _ Shared02.fact80 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic55 _ _ _ Shared02.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(CompactSpace (sp9)) :=
  have _h474 : Nonempty ℕ := condition161
  have _h475 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic44 _ _ _ Shared03.fact98 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(LocallyCompactSpace (sp9)) :=
  have _h478 : Nonempty ℕ := condition161
  have _h479 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic41 _ _ _ Shared03.fact214 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact184 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact169 Shared03.fact217 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact185 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic48 _ _ _ Shared03.fact209 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact186 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h486 : Nonempty ℕ := condition161
  have _h487 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic163 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact183 Shared03.fact196 Shared03.fact210 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact188 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h492 : Nonempty ℕ := condition161
  have _h493 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic37 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact183 Shared03.fact116 Shared03.fact196 Shared03.fact224 Shared03.fact210 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact189 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact190 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h498 : Nonempty ℕ := condition161
  have _h499 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic55 _ _ _ Shared02.fact103 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : SecondCountableTopology (sp9) :=
  propLogic34 _ _ _ Shared03.fact120 Shared03.fact224 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact192 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  have _h505 : Nonempty ℕ := condition161
  have _h506 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic41 _ _ _ Shared03.fact201 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h508 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h501 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact191 fact192 h508
  exact h501
private theorem fact194 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic173 _ _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact202 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic34 _ _ _ Shared03.fact93 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact196 : CompletelyNormalSpace (sp9) :=
  have _h515 : Nonempty ℕ := condition161
  propLogic109 _ _ _ Shared03.fact79 Shared03.fact194 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact197 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic19 _ _ _ _ fact191 fact196 fact195 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp9)))
private theorem fact198 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic34 _ _ _ Shared03.fact129 Shared03.fact191 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact199 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic34 _ _ _ Shared03.fact116 Shared03.fact223 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact200 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic27 _ _ _ Shared03.fact213 Shared03.fact200 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact201 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ Shared03.fact204 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact202 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ Shared03.fact210 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact203 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact202 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h531 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h530 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic235 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared03.fact196 Shared03.fact223 Shared03.fact201 h531
  exact h530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition205 : Nonempty (ℕ → Bool) := by
  have h534 : Nonempty (ℕ → Bool) := inferInstance
  exact h534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition206 : Nonempty TopologyByExample.MetricFan := by
  have h536 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := by
  have h535 : Nonempty (ℕ → Bool) := condition205
  let : Nonempty (ℕ → Bool) := h535
  have h537 : Nonempty TopologyByExample.MetricFan := condition206
  let : Nonempty TopologyByExample.MetricFan := h537
  have h533 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  exact h533
private theorem fact208 : ¬(PreconnectedSpace (sp1)) :=
  have _h538 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition207
  have _h539 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact209 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h542 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition207
  have _h543 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact210 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact275 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact211 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact212 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic94 _ _ _ Shared02.fact338 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact213 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact212 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact214 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact291 Shared02.fact349 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact345 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact216 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact352 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact218 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact282 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact219 : ¬(DiscreteTopology (sp1)) :=
  propLogic92 _ _ _ Shared00.fact272 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact220 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact346 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact222 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact208 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact223 : ¬(CompactSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact245 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact224 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact263 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact225 : SigmaCompactSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact256 Shared02.fact343 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact226 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact279 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic93 _ _ _ Shared00.fact274 Shared02.fact340 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition228 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h583 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h583
private theorem fact229 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h582 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition207
  have _h584 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition228
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact287 Shared02.fact326 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact229 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact231 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h589 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition207
  have _h590 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition228
  propLogic203 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact284 Shared02.fact328 Shared00.fact287 Shared02.fact326 Shared00.fact264 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact233 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic116 _ _ _ Shared00.fact281 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : SecondCountableTopology (sp1) :=
  propLogic91 _ _ _ Shared00.fact259 Shared02.fact327 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact235 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic94 _ _ _ Shared02.fact336 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h601 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h596 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact234 fact235 h601
  exact h596
private theorem fact237 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact271 Shared02.fact332 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact273 Shared02.fact333 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact239 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact267 Shared02.fact334 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact292 Shared02.fact353 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact250 Shared02.fact323 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact242 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact284 Shared02.fact328 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition243 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h616 : Nonempty (ℕ → Bool) := condition205
  let : Nonempty (ℕ → Bool) := h616
  have h617 : Nonempty ℕ := condition161
  let : Nonempty ℕ := h617
  have h615 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h615
private theorem fact244 : ¬(PreconnectedSpace (sp6)) :=
  have _h618 : Nonempty ((ℕ → Bool) × (ℕ)) := condition243
  have _h619 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h622 : Nonempty ((ℕ → Bool) × (ℕ)) := condition243
  have _h623 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact161 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact244 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact248 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic94 _ _ _ Shared02.fact338 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact248 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact250 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact187 Shared02.fact349 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact251 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic94 _ _ _ Shared02.fact345 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic94 _ _ _ Shared02.fact352 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic94 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact254 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact174 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(DiscreteTopology (sp6)) :=
  propLogic92 _ _ _ Shared03.fact151 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic94 _ _ _ Shared02.fact346 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact258 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact259 : ¬(CompactSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact127 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : LocallyCompactSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact159 Shared02.fact329 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact261 : SigmaCompactSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact179 Shared02.fact343 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact262 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact170 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact263 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic93 _ _ _ Shared03.fact153 Shared02.fact340 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact264 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h662 : Nonempty ((ℕ → Bool) × (ℕ)) := condition243
  have _h663 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition228
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact184 Shared02.fact326 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h668 : Nonempty ((ℕ → Bool) × (ℕ)) := condition243
  have _h669 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition228
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact177 Shared02.fact328 Shared03.fact184 Shared02.fact326 Shared02.fact331 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact265 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact268 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic116 _ _ _ Shared03.fact172 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : SecondCountableTopology (sp6) :=
  propLogic91 _ _ _ Shared03.fact175 Shared02.fact327 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic94 _ _ _ Shared02.fact336 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h680 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h675 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact269 fact270 h680
  exact h675
private theorem fact272 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact150 Shared02.fact332 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact273 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact152 Shared02.fact333 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact274 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact145 Shared02.fact334 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact275 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact188 Shared02.fact353 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact276 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact130 Shared02.fact323 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact277 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact177 Shared02.fact328 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact278 : ¬(PreconnectedSpace (sp3)) :=
  have _h694 : Nonempty TopologyByExample.MetricFan := condition206
  have _h695 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact279 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h698 : Nonempty TopologyByExample.MetricFan := condition206
  have _h699 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact280 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic92 _ _ _ Shared01.fact163 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact282 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic94 _ _ _ Shared02.fact338 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact283 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact282 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact284 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic91 _ _ _ Shared01.fact174 Shared02.fact349 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact285 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact345 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact286 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact352 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact351 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : ¬(DiscreteTopology (sp3)) :=
  propLogic92 _ _ _ Shared01.fact159 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact290 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact346 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact292 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact278 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact293 : ¬(CompactSpace (sp3)) :=
  propLogic92 _ _ _ Shared01.fact149 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact294 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic92 _ _ _ Shared01.fact145 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : SigmaCompactSpace (sp3) :=
  propLogic91 _ _ _ Shared01.fact169 Shared02.fact343 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact296 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic92 _ _ _ Shared01.fact164 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact297 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic159 _ _ _ Shared01.fact162 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact298 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h738 : Nonempty TopologyByExample.MetricFan := condition206
  have _h739 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition228
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact173 Shared02.fact326 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact299 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact300 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic184 _ _ _ _ _ _ _ Shared01.fact167 Shared02.fact327 Shared01.fact150 Shared01.fact159 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact301 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact302 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic116 _ _ _ Shared01.fact166 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact303 : SecondCountableTopology (sp3) :=
  propLogic91 _ _ _ Shared01.fact167 Shared02.fact327 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact304 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic94 _ _ _ Shared02.fact336 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h754 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h749 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact303 fact304 h754
  exact h749
private theorem fact306 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic91 _ _ _ Shared01.fact158 Shared02.fact332 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact307 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic91 _ _ _ Shared01.fact160 Shared02.fact333 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact308 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic91 _ _ _ Shared01.fact156 Shared02.fact334 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic91 _ _ _ Shared01.fact175 Shared02.fact353 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact310 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic91 _ _ _ Shared01.fact152 Shared02.fact323 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact311 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic91 _ _ _ Shared01.fact168 Shared02.fact328 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition312 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h769 : Nonempty ℕ := condition161
  let : Nonempty ℕ := h769
  have h768 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h768
private theorem fact313 : ¬(PreconnectedSpace (sp4)) :=
  have _h770 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition312
  have _h771 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact314 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h774 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition312
  have _h775 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact315 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic94 _ _ _ Shared02.fact330 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact316 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact317 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic94 _ _ _ Shared02.fact338 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact318 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact317 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact319 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic91 _ _ _ Shared02.fact502 Shared02.fact349 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact320 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic94 _ _ _ Shared02.fact345 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact321 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic94 _ _ _ Shared02.fact352 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic94 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact323 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic94 _ _ _ Shared02.fact351 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact324 : ¬(DiscreteTopology (sp4)) :=
  propLogic94 _ _ _ Shared02.fact335 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic94 _ _ _ Shared02.fact346 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact326 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact314 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact327 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact313 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact328 : ¬(CompactSpace (sp4)) :=
  propLogic92 _ _ _ Shared02.fact462 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : LocallyCompactSpace (sp4) :=
  propLogic91 _ _ _ Shared02.fact484 Shared02.fact329 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact330 : SigmaCompactSpace (sp4) :=
  propLogic91 _ _ _ Shared02.fact498 Shared02.fact343 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact331 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic94 _ _ _ Shared02.fact344 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact332 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic159 _ _ _ Shared02.fact482 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact333 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h814 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition312
  have _h815 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition228
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact499 Shared02.fact326 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact334 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact335 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic184 _ _ _ _ _ _ _ Shared02.fact494 Shared02.fact327 Shared02.fact493 Shared02.fact477 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact336 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact337 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic118 _ _ _ Shared02.fact348 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact338 : SecondCountableTopology (sp4) :=
  propLogic91 _ _ _ Shared02.fact494 Shared02.fact327 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact339 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic94 _ _ _ Shared02.fact336 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h830 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h825 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact338 fact339 h830
  exact h825
private theorem fact341 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic91 _ _ _ Shared02.fact475 Shared02.fact332 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact342 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic91 _ _ _ Shared02.fact479 Shared02.fact333 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact343 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic91 _ _ _ Shared02.fact473 Shared02.fact334 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact344 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic91 _ _ _ Shared02.fact504 Shared02.fact353 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact345 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic91 _ _ _ Shared02.fact471 Shared02.fact323 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact346 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic91 _ _ _ Shared02.fact496 Shared02.fact328 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition347 : Nonempty ℝ := by
  have h844 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h844
private theorem fact348 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h845 : Nonempty ℝ := condition347
  have _h846 : Nonempty ℝ := condition347
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact349 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h849 : Nonempty ℝ := condition347
  have _h850 : Nonempty ℝ := condition347
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact350 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact348 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact351 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ)) :=
  propLogic0 _ _ _ Shared02.fact373 Shared02.fact375 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ ℝ)))
private theorem fact352 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic65 _ _ Shared03.fact261 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact353 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic65 _ _ Shared03.fact247 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact354 : ¬(ContractibleSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact349 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic5 _ _ fact348 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact356 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic65 _ _ Shared03.fact232 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact357 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic84 _ _ Shared03.fact253 Shared03.fact253 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact358 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic84 _ _ Shared03.fact265 Shared03.fact265 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact359 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact360 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact361 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact362 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic68 _ _ Shared03.fact260 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact363 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := TopologyByExample.PolishSpaces.puncturedOpenInterval_linearlyOrderable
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
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact43, fact44, fact45, fact46, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact47, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact67, fact68, fact69, fact71, fact70, fact72, fact73, fact74, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact43) (dec_false fact44) (dec_true fact45) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact47) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact71) (dec_false fact70) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact76, fact77⟩, realises12⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact78, fact79, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact102, fact103, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact78) (dec_true fact79) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact102) (dec_false fact103) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact115, fact116⟩, realises14⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared02.fact226, Shared02.fact272, Shared02.fact260, fact117, fact118, Shared02.fact306, Shared02.fact305, Shared02.fact309, Shared02.fact315, Shared02.fact284, Shared02.fact244, Shared02.fact280, fact119, fact93, Shared02.fact247, Shared02.fact220, Shared02.fact253, Shared02.fact294, Shared02.fact268, Shared02.fact251, fact120, fact121, fact122, fact123, Shared02.fact282, fact124, fact35, Shared02.fact240, Shared02.fact245, Shared02.fact235, Shared02.fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared02.fact226) (dec_true Shared02.fact272) (dec_true Shared02.fact260) (dec_false fact117) (dec_false fact118) (dec_false Shared02.fact306) (dec_false Shared02.fact305) (dec_false Shared02.fact309) (dec_false Shared02.fact315) (dec_false Shared02.fact284) (dec_false Shared02.fact244) (dec_false Shared02.fact280) (dec_false fact119) (dec_true fact93) (dec_false Shared02.fact247) (dec_false Shared02.fact220) (dec_false Shared02.fact253) (dec_true Shared02.fact294) (dec_false Shared02.fact268) (dec_false Shared02.fact251) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false Shared02.fact282) (dec_false fact124) (dec_false fact35) (dec_false Shared02.fact240) (dec_false Shared02.fact245) (dec_false Shared02.fact235) (dec_false Shared02.fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared02.fact214, Shared02.fact292⟩, realises15⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact127, fact128, fact129, fact130, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact131, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact154, fact153, fact155, fact156, fact157, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_false fact130) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact131) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact154) (dec_false fact153) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact159, fact160⟩, realises30⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact179, fact180, fact181, fact182, fact183, fact174, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact193, fact192, fact178, fact194, fact195, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact174) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact193) (dec_false fact192) (dec_false fact178) (dec_true fact194) (dec_true fact195) (dec_true fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact198, fact199⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared03.fact196, Shared03.fact195, Shared03.fact216, fact200, fact201, Shared03.fact219, Shared03.fact225, Shared03.fact226, Shared03.fact228, Shared03.fact222, Shared03.fact200, Shared03.fact220, Shared03.fact204, fact92, Shared03.fact203, Shared03.fact190, Shared03.fact214, Shared03.fact211, Shared03.fact217, Shared03.fact209, Shared03.fact210, fact202, Shared03.fact197, fact203, Shared03.fact221, fact204, Shared03.fact201, Shared03.fact199, Shared03.fact202, Shared03.fact198, Shared03.fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared03.fact196) (dec_true Shared03.fact195) (dec_true Shared03.fact216) (dec_false fact200) (dec_false fact201) (dec_false Shared03.fact219) (dec_false Shared03.fact225) (dec_false Shared03.fact226) (dec_false Shared03.fact228) (dec_false Shared03.fact222) (dec_false Shared03.fact200) (dec_false Shared03.fact220) (dec_false Shared03.fact204) (dec_true fact92) (dec_false Shared03.fact203) (dec_false Shared03.fact190) (dec_false Shared03.fact214) (dec_true Shared03.fact211) (dec_false Shared03.fact217) (dec_false Shared03.fact209) (dec_false Shared03.fact210) (dec_false fact202) (dec_false Shared03.fact197) (dec_false fact203) (dec_false Shared03.fact221) (dec_false fact204) (dec_false Shared03.fact201) (dec_false Shared03.fact199) (dec_true Shared03.fact202) (dec_true Shared03.fact198) (dec_true Shared03.fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared03.fact191, Shared03.fact223⟩, realises73⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact208, fact209, fact210, fact211, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact212, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact229, fact230, fact231, fact232, fact233, fact236, fact235, fact237, fact238, fact239, fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact212) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact236) (dec_false fact235) (dec_true fact237) (dec_true fact238) (dec_true fact239) (dec_true fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact241, fact242⟩, realises107⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact244, fact245, fact246, fact247, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact248, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact271, fact270, fact272, fact273, fact274, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact248) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact271) (dec_false fact270) (dec_true fact272) (dec_true fact273) (dec_true fact274) (dec_true fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact276, fact277⟩, realises112⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact278, fact279, fact280, fact281, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact282, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact305, fact304, fact306, fact307, fact308, fact309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact282) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact305) (dec_false fact304) (dec_true fact306) (dec_true fact307) (dec_true fact308) (dec_true fact309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact310, fact311⟩, realises132⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact313, fact314, fact315, fact316, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact317, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact340, fact339, fact341, fact342, fact343, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact317) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact340) (dec_false fact339) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_true fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact345, fact346⟩, realises135⟩
-- 0010000000001000110011110111111: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ))) ∧ (LocallyConnectedSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ))) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ)) ∧ (¬(ContractibleSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ))) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (LocallyCompactSpace (ℝ ⊕ ℝ)) ∧ (SigmaCompactSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ)) := ⟨fact348, fact349, Shared02.fact366, fact350, fact351, Shared02.fact375, Shared02.fact374, Shared02.fact376, Shared02.fact381, fact352, fact353, Shared02.fact368, Shared02.fact364, fact354, fact355, fact356, fact357, fact358, Shared02.fact367, Shared02.fact365, fact361, fact360, Shared02.fact356, fact359, fact362, fact363, Shared02.fact360, Shared02.fact359, Shared02.fact362, Shared02.fact357, Shared02.fact380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact348) (dec_false fact349) (dec_true Shared02.fact366) (dec_false fact350) (dec_false fact351) (dec_false Shared02.fact375) (dec_false Shared02.fact374) (dec_false Shared02.fact376) (dec_false Shared02.fact381) (dec_false fact352) (dec_false fact353) (dec_false Shared02.fact368) (dec_true Shared02.fact364) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_false Shared02.fact367) (dec_false Shared02.fact365) (dec_true fact361) (dec_true fact360) (dec_true Shared02.fact356) (dec_true fact359) (dec_false fact362) (dec_true fact363) (dec_true Shared02.fact360) (dec_true Shared02.fact359) (dec_true Shared02.fact362) (dec_true Shared02.fact357) (dec_true Shared02.fact380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, ⟨Shared02.fact355, Shared02.fact369⟩, realises182⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
