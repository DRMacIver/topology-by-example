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
  propLogic10 _ _ _ Shared00.fact240 Shared01.fact362 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic192 _ _ _ Shared01.fact385 Shared01.fact383 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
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
  propLogic101 _ _ _ fact1 («conditional_rule.product-path-connected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h16 : Nonempty (sp7) := condition4
  have _h17 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic101 _ _ _ Shared01.fact366 («conditional_rule.product-locally-connected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic116 _ _ _ Shared00.fact309 Shared01.fact383 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact9 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h24 : Nonempty (sp7) := condition4
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic99 _ _ _ Shared00.fact320 («conditional_rule.product-totally-path-disconnected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h28 : Nonempty (sp7) := condition4
  have _h29 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic99 _ _ _ Shared00.fact319 («conditional_rule.product-totally-disconnected» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h32 : Nonempty (sp7) := condition4
  have _h33 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic99 _ _ _ Shared00.fact323 («conditional_rule.product-totally-separated» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h36 : Nonempty (sp7) := condition4
  have _h37 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic99 _ _ _ Shared00.fact328 («conditional_rule.product-zero-dimensional» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h40 : Nonempty (sp7) := condition4
  have _h41 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic99 _ _ _ Shared00.fact298 («conditional_rule.product-scattered» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(DiscreteTopology (sp0)) :=
  have _h44 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic39 _ _ Shared00.fact259 («conditional_rule.product-discrete-first-factor» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact16 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h47 : Nonempty (sp7) := condition4
  have _h48 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ Shared00.fact294 («conditional_rule.product-punctiform-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h51 : Nonempty (sp7) := condition4
  have _h52 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact229 Shared00.fact314 Shared00.fact266 Shared01.fact381 («conditional_rule.product-cds-polish-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact18 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact19 : ¬(ContractibleSpace (sp0)) :=
  propLogic101 _ _ _ fact18 («conditional_rule.product-contractible» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic117 _ _ _ Shared00.fact262 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(CompactSpace (sp0)) :=
  have _h61 : Nonempty (sp7) := condition4
  have _h62 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic99 _ _ _ Shared00.fact234 («conditional_rule.product-compact» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(LocallyCompactSpace (sp0)) :=
  have _h65 : Nonempty (sp7) := condition4
  have _h66 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ Shared00.fact268 («conditional_rule.product-locally-compact-factors» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : SigmaCompactSpace (sp0) :=
  propLogic10 _ _ _ Shared00.fact308 Shared01.fact379 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic100 _ _ _ Shared00.fact284 Shared01.fact380 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic99 _ _ _ Shared00.fact266 («conditional_rule.product-has-isolated-point» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : T2Space (sp0) :=
  propLogic10 _ _ _ Shared00.fact315 Shared01.fact378 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact27 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic120 _ _ _ _ fact26 fact22 fact24 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact29 : SecondCountableTopology (sp0) :=
  propLogic10 _ _ _ Shared00.fact304 Shared01.fact363 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : TopologyByExample.KCSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ Shared01.fact378 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact31 : TopologyByExample.WellFilteredSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact32 : BaireSpace (sp0) :=
  have _h88 : Nonempty (sp7) := condition4
  have _h89 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic234 _ _ _ _ _ _ _ Shared00.fact229 Shared01.fact365 fact31 («conditional_rule.product-baire-transfers» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact33 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic88 _ _ _ _ _ _ fact23 fact29 fact26 fact32 fact22 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact34 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact35 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h95 : Nonempty (sp7) := condition4
  have _h96 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ Shared00.fact296 («conditional_rule.product-rigid-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact36 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h99 : Nonempty (sp7) := condition4
  have _h100 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic216 _ _ _ _ _ Shared01.fact352 Shared01.fact377 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h104 : Nonempty (ℕ → unitInterval) := condition2
  have _h105 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic138 _ _ _ Shared01.fact96 Shared02.fact226 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact38 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h107 : Nonempty (sp7) := condition4
  have _h108 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ fact37 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h111 : Nonempty (sp7) := condition4
  have _h112 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ Shared00.fact255 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h115 : Nonempty (sp7) := condition4
  have _h116 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ Shared00.fact260 («conditional_rule.product-finite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact41 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h119 : Nonempty (sp7) := condition4
  have _h120 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ Shared00.fact250 («conditional_rule.product-countable-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h123 : Nonempty (sp7) := condition4
  have _h124 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic117 _ _ _ Shared00.fact324 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic10 _ _ _ Shared00.fact228 Shared01.fact359 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic10 _ _ _ Shared00.fact307 Shared01.fact364 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp7)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : ¬(PreconnectedSpace (sp8)) :=
  have _h131 : Nonempty (ℕ → unitInterval) := condition2
  have _h132 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact46 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h135 : Nonempty (ℕ → unitInterval) := condition2
  have _h136 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact47 : LocallyConnectedSpace (sp8) :=
  propLogic56 _ _ _ Shared01.fact85 Shared02.fact224 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact48 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact49 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic40 _ _ _ Shared01.fact76 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact50 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact51 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact96 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact52 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact107 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact53 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact109 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact54 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact112 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact55 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact99 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact56 : ¬(DiscreteTopology (sp8)) :=
  propLogic40 _ _ _ Shared01.fact74 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact57 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact97 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact58 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact59 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact60 : ¬(CompactSpace (sp8)) :=
  propLogic33 _ _ _ Shared02.fact201 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact61 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic33 _ _ _ Shared02.fact222 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact62 : SigmaCompactSpace (sp8) :=
  propLogic56 _ _ _ Shared01.fact88 Shared02.fact219 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact63 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact89 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact64 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic45 _ _ _ Shared01.fact78 Shared02.fact218 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact65 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h175 : Nonempty (ℕ → unitInterval) := condition2
  have _h176 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic235 _ _ _ _ _ Shared01.fact81 Shared02.fact222 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact67 : SecondCountableTopology (sp8) :=
  propLogic56 _ _ _ Shared01.fact65 Shared02.fact231 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact68 : T2Space (sp8) :=
  propLogic56 _ _ _ Shared01.fact87 Shared02.fact214 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact69 : BaireSpace (sp8) :=
  propLogic56 _ _ _ Shared01.fact51 Shared02.fact199 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact70 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic88 _ _ _ _ _ _ fact62 fact67 fact68 fact69 fact61 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp8)))
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact72 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact98 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact73 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic40 _ _ _ Shared01.fact75 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h195 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h192 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact67 fact73 h195
  exact h192
private theorem fact75 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact71 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact76 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact70 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact77 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact67 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact78 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic40 _ _ _ Shared01.fact66 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact79 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic56 _ _ _ Shared01.fact50 Shared02.fact198 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact80 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic56 _ _ _ Shared01.fact101 Shared02.fact230 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact81 : PreconnectedSpace (sp2) :=
  propLogic10 _ _ _ Shared00.fact240 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact82 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic10 _ _ _ Shared00.fact288 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.CombSpace := by
  have h214 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h214
private theorem fact84 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h213 : Nonempty (sp7) := condition4
  have _h215 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic101 _ _ _ Shared01.fact24 («conditional_rule.product-locally-connected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic116 _ _ _ Shared00.fact309 Shared01.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact85 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact87 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h222 : Nonempty (sp7) := condition4
  have _h223 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic101 _ _ _ Shared01.fact41 («conditional_rule.product-totally-path-disconnected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h226 : Nonempty (sp7) := condition4
  have _h227 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic101 _ _ _ Shared01.fact36 («conditional_rule.product-totally-disconnected» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact89 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h230 : Nonempty (sp7) := condition4
  have _h231 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic101 _ _ _ Shared01.fact42 («conditional_rule.product-totally-separated» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact90 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h234 : Nonempty (sp7) := condition4
  have _h235 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic101 _ _ _ Shared01.fact45 («conditional_rule.product-zero-dimensional» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h238 : Nonempty (sp7) := condition4
  have _h239 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic101 _ _ _ Shared01.fact39 («conditional_rule.product-scattered» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact92 : ¬(DiscreteTopology (sp2)) :=
  have _h242 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic39 _ _ Shared00.fact259 («conditional_rule.product-discrete-first-factor» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact93 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h245 : Nonempty (sp7) := condition4
  have _h246 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic119 _ _ _ Shared01.fact37 («conditional_rule.product-punctiform-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact94 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h249 : Nonempty (sp7) := condition4
  have _h250 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact229 Shared00.fact314 Shared00.fact266 Shared01.fact36 («conditional_rule.product-cds-polish-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact95 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact96 : ContractibleSpace (sp7) :=
  propLogic56 _ _ _ Shared01.fact60 fact95 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact97 : ContractibleSpace (sp2) :=
  propLogic98 _ _ _ fact96 Shared01.fact12 («conditional_rule.product-contractible» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic117 _ _ _ Shared00.fact262 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : ¬(CompactSpace (sp2)) :=
  have _h259 : Nonempty (sp7) := condition4
  have _h260 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic99 _ _ _ Shared00.fact234 («conditional_rule.product-compact» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(LocallyCompactSpace (sp2)) :=
  have _h263 : Nonempty (sp7) := condition4
  have _h264 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic117 _ _ _ Shared00.fact268 («conditional_rule.product-locally-compact-factors» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact101 : SigmaCompactSpace (sp2) :=
  propLogic10 _ _ _ Shared00.fact308 Shared01.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic100 _ _ _ Shared00.fact284 Shared01.fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact103 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic101 _ _ _ Shared01.fact28 («conditional_rule.product-has-isolated-point» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : T2Space (sp2) :=
  propLogic10 _ _ _ Shared00.fact315 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic120 _ _ _ _ fact104 fact100 fact102 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h3 := h3))
private theorem fact106 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact107 : SecondCountableTopology (sp2) :=
  propLogic10 _ _ _ Shared00.fact304 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : BaireSpace (sp2) :=
  have _h282 : Nonempty (sp7) := condition4
  have _h283 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic234 _ _ _ _ _ _ _ Shared00.fact229 Shared01.fact33 Shared01.fact44 («conditional_rule.product-baire-transfers» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic88 _ _ _ _ _ _ fact101 fact107 fact104 fact108 fact100 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact110 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h289 : Nonempty (sp7) := condition4
  have _h290 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic119 _ _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact112 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h293 : Nonempty (sp7) := condition4
  have _h294 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic216 _ _ _ _ _ Shared01.fact1 Shared01.fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact113 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h297 : Nonempty (sp7) := condition4
  have _h298 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic116 _ _ _ Shared00.fact320 Shared01.fact41 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact114 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h301 : Nonempty (sp7) := condition4
  have _h302 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic117 _ _ _ Shared00.fact255 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact115 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h305 : Nonempty (sp7) := condition4
  have _h306 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic117 _ _ _ Shared00.fact260 («conditional_rule.product-finite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact116 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h309 : Nonempty (sp7) := condition4
  have _h310 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic117 _ _ _ Shared00.fact250 («conditional_rule.product-countable-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact117 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h313 : Nonempty (sp7) := condition4
  have _h314 : Nonempty TopologyByExample.CombSpace := condition83
  propLogic117 _ _ _ Shared00.fact324 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact118 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic10 _ _ _ Shared00.fact228 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact119 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic10 _ _ _ Shared00.fact307 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp7)) (Y := (TopologyByExample.CombSpace)))
private theorem fact120 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic138 _ _ _ Shared01.fact102 Shared02.fact217 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact121 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact120 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact122 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  have _h325 : Nonempty (ℕ → unitInterval) := condition2
  have _h326 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic86 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact51 Shared01.fact104 Shared01.fact78 Shared02.fact232 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact123 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic120 _ _ _ _ Shared00.fact315 Shared00.fact268 Shared00.fact284 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp7)) (h3 := h3))
private theorem fact124 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact123 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact125 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic55 _ _ _ _ _ Shared00.fact240 Shared00.fact304 Shared00.fact229 fact123 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact126 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact127 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h337 : Nonempty (ℕ → unitInterval) := condition2
  have _h338 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic150 _ _ _ _ _ Shared01.fact53 Shared01.fact79 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition128 : Nonempty (sp8) := by
  have h342 : Nonempty (ℕ → unitInterval) := condition2
  let : Nonempty (ℕ → unitInterval) := h342
  have h341 : Nonempty (sp8) := inferInstance
  exact h341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty Bool := by
  have h345 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h345
  have h344 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h345
    exact (inferInstance))
  exact h344
private theorem fact130 : ¬(PreconnectedSpace (sp5)) :=
  have _h343 : Nonempty (sp8) := condition128
  have _h346 : Nonempty Bool := condition129
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (sp8)) (Y := (Bool)))
private theorem fact131 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h349 : Nonempty (sp8) := condition128
  have _h350 : Nonempty Bool := condition129
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (sp8)) (Y := (Bool)))
private theorem fact132 : LocallyConnectedSpace (sp5) :=
  propLogic98 _ _ _ fact47 Shared03.fact96 («conditional_rule.sum-locally-connected» (X := (sp8)) (Y := (Bool)))
private theorem fact133 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact134 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic99 _ _ _ fact49 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp8)) (Y := (Bool)))
private theorem fact135 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact136 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic99 _ _ _ fact51 («conditional_rule.sum-totally-path-disconnected» (X := (sp8)) (Y := (Bool)))
private theorem fact137 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic99 _ _ _ fact52 («conditional_rule.sum-totally-disconnected» (X := (sp8)) (Y := (Bool)))
private theorem fact138 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic99 _ _ _ fact53 («conditional_rule.sum-totally-separated» (X := (sp8)) (Y := (Bool)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic99 _ _ _ fact54 («conditional_rule.sum-zero-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact140 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic99 _ _ _ fact55 («conditional_rule.sum-scattered» (X := (sp8)) (Y := (Bool)))
private theorem fact141 : ¬(DiscreteTopology (sp5)) :=
  propLogic99 _ _ _ fact56 («conditional_rule.sum-discrete» (X := (sp8)) (Y := (Bool)))
private theorem fact142 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic99 _ _ _ fact57 («conditional_rule.sum-punctiform» (X := (sp8)) (Y := (Bool)))
private theorem fact143 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact144 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact130 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact145 : ¬(CompactSpace (sp5)) :=
  propLogic99 _ _ _ fact60 («conditional_rule.sum-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact146 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic99 _ _ _ fact61 («conditional_rule.sum-locally-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact147 : SigmaCompactSpace (sp5) :=
  propLogic98 _ _ _ fact62 Shared03.fact104 («conditional_rule.sum-sigma-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact148 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic101 _ _ _ Shared03.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (sp8)) (Y := (Bool)))
private theorem fact149 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic102 _ _ _ Shared03.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp8)) (Y := (Bool)))
private theorem fact150 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h389 : Nonempty (sp8) := condition128
  have _h390 : Nonempty Bool := condition129
  propLogic160 _ _ _ _ _ fact52 Shared03.fact98 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp8)) (Y := (Bool)))
private theorem fact151 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact152 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic163 _ _ _ _ _ _ _ _ _ _ fact80 Shared03.fact103 fact64 Shared03.fact70 fact70 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp8)) (Y := (Bool)))
private theorem fact153 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact154 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic119 _ _ _ Shared03.fact101 («conditional_rule.sum-not-rigid-clauses» (X := (sp8)) (Y := (Bool)))
private theorem fact155 : SecondCountableTopology (sp5) :=
  propLogic98 _ _ _ fact67 Shared03.fact102 («conditional_rule.sum-second-countable» (X := (sp8)) (Y := (Bool)))
private theorem fact156 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic99 _ _ _ fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (sp8)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h405 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h400 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact155 fact156 h405
  exact h400
private theorem fact158 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic99 _ _ _ fact75 («conditional_rule.sum-dim-at-most-one» (X := (sp8)) (Y := (Bool)))
private theorem fact159 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic99 _ _ _ fact76 («conditional_rule.sum-finite-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact160 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic99 _ _ _ fact77 («conditional_rule.sum-countable-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact161 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic99 _ _ _ fact78 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp8)) (Y := (Bool)))
private theorem fact162 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic98 _ _ _ fact79 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := (sp8)) (Y := (Bool)))
private theorem fact163 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic98 _ _ _ fact80 Shared03.fact103 («conditional_rule.sum-separable» (X := (sp8)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition164 : Nonempty ℕ := by
  have h420 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h420
  have h419 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h420
    exact (inferInstance))
  exact h419
private theorem fact165 : ¬(PreconnectedSpace (sp9)) :=
  have _h421 : Nonempty ℕ := condition164
  have _h422 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic40 _ _ _ Shared02.fact79 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h425 : Nonempty ℕ := condition164
  have _h426 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic40 _ _ _ Shared02.fact80 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact167 : LocallyConnectedSpace (sp9) :=
  propLogic34 _ _ _ Shared02.fact97 Shared02.fact224 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic138 _ _ _ Shared02.fact78 Shared02.fact217 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact170 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h435 : Nonempty ℕ := condition164
  have _h436 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact171 : ¬(TotallyDisconnectedSpace (sp9)) :=
  have _h439 : Nonempty ℕ := condition164
  have _h440 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic33 _ _ _ Shared02.fact232 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact172 : ¬(TotallySeparatedSpace (sp9)) :=
  have _h443 : Nonempty ℕ := condition164
  have _h444 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic33 _ _ _ Shared02.fact233 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h447 : Nonempty ℕ := condition164
  have _h448 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic33 _ _ _ Shared02.fact235 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  have _h451 : Nonempty ℕ := condition164
  have _h452 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic33 _ _ _ Shared02.fact229 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact175 : ¬(DiscreteTopology (sp9)) :=
  have _h455 : Nonempty ℕ := condition164
  propLogic39 _ _ Shared02.fact209 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact176 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  have _h458 : Nonempty ℕ := condition164
  have _h459 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic51 _ _ _ Shared02.fact227 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : SigmaCompactSpace (sp9) :=
  propLogic34 _ _ _ Shared02.fact108 Shared02.fact219 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ Shared02.fact202 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : RegularSpace (sp9) :=
  propLogic34 _ _ _ Shared02.fact105 fact178 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : T1Space (sp9) :=
  propLogic34 _ _ _ Shared02.fact110 Shared02.fact215 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  have _h471 : Nonempty ℕ := condition164
  have _h472 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic51 _ _ _ Shared02.fact208 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic95 _ _ _ _ _ fact177 fact179 fact180 fact181 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp9)))
private theorem fact183 : ¬(ContractibleSpace (sp9)) :=
  propLogic40 _ _ _ Shared02.fact81 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact184 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic47 _ _ _ Shared02.fact89 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact185 : ¬(CompactSpace (sp9)) :=
  have _h480 : Nonempty ℕ := condition164
  have _h481 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic40 _ _ _ Shared02.fact73 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact186 : ¬(LocallyCompactSpace (sp9)) :=
  have _h484 : Nonempty ℕ := condition164
  have _h485 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic51 _ _ _ Shared02.fact222 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic45 _ _ _ Shared02.fact99 Shared02.fact225 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact188 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic33 _ _ _ Shared02.fact218 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact189 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact190 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h492 : Nonempty ℕ := condition164
  have _h493 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic162 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact103 Shared02.fact206 fact189 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact192 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h498 : Nonempty ℕ := condition164
  have _h499 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic83 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact103 Shared02.fact82 Shared02.fact206 Shared02.fact231 fact189 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact194 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h504 : Nonempty ℕ := condition164
  have _h505 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic47 _ _ _ Shared02.fact106 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : SecondCountableTopology (sp9) :=
  propLogic34 _ _ _ Shared02.fact107 Shared02.fact231 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact196 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  have _h511 : Nonempty ℕ := condition164
  have _h512 : Nonempty TopologyByExample.RationalTangentDisc := condition3
  propLogic51 _ _ _ Shared02.fact210 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h514 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h507 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact195 fact196 h514
  exact h507
private theorem fact198 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic172 _ _ _ _ _ _ _ _ Shared02.fact68 Shared02.fact211 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact199 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic34 _ _ _ Shared02.fact86 Shared02.fact207 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact200 : CompletelyNormalSpace (sp9) :=
  have _h521 : Nonempty ℕ := condition164
  propLogic35 _ _ _ Shared02.fact68 Shared02.fact204 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact201 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic20 _ _ _ _ fact195 fact200 fact199 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp9)))
private theorem fact202 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic34 _ _ _ Shared02.fact74 Shared02.fact198 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact203 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic34 _ _ _ Shared02.fact82 Shared02.fact230 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact204 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic103 _ _ _ Shared02.fact221 Shared02.fact209 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact205 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ Shared02.fact213 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact206 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact189 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact207 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
private theorem fact208 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h537 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h536 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic236 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared02.fact206 Shared02.fact230 Shared02.fact210 h537
  exact h536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition210 : Nonempty (ℕ → Bool) := by
  have h540 : Nonempty (ℕ → Bool) := inferInstance
  exact h540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition211 : Nonempty TopologyByExample.MetricFan := by
  have h542 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition212 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := by
  have h541 : Nonempty (ℕ → Bool) := condition210
  let : Nonempty (ℕ → Bool) := h541
  have h543 : Nonempty TopologyByExample.MetricFan := condition211
  let : Nonempty TopologyByExample.MetricFan := h543
  have h539 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  exact h539
private theorem fact213 : ¬(PreconnectedSpace (sp1)) :=
  have _h544 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition212
  have _h545 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact214 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h548 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition212
  have _h549 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact334 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact216 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact217 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic101 _ _ _ Shared01.fact374 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact218 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact217 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact219 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact350 Shared01.fact385 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact220 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic101 _ _ _ Shared01.fact381 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic101 _ _ _ Shared01.fact388 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact222 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic101 _ _ _ Shared01.fact390 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact223 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact341 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact224 : ¬(DiscreteTopology (sp1)) :=
  propLogic99 _ _ _ Shared01.fact331 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact225 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic101 _ _ _ Shared01.fact382 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact226 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact227 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact213 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact228 : ¬(CompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact309 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact229 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact322 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : SigmaCompactSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact315 Shared01.fact379 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact338 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic100 _ _ _ Shared01.fact333 Shared01.fact376 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition233 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h589 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h589
private theorem fact234 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h588 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition212
  have _h590 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition233
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact346 Shared01.fact362 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact235 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact236 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h595 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition212
  have _h596 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition233
  propLogic203 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact343 Shared01.fact364 Shared01.fact346 Shared01.fact362 Shared01.fact323 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact238 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic117 _ _ _ Shared01.fact340 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact239 : SecondCountableTopology (sp1) :=
  propLogic98 _ _ _ Shared01.fact318 Shared01.fact363 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic101 _ _ _ Shared01.fact372 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h607 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h602 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact239 fact240 h607
  exact h602
private theorem fact242 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact330 Shared01.fact368 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact243 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact332 Shared01.fact369 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact244 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact326 Shared01.fact370 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact351 Shared01.fact389 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact304 Shared01.fact359 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact343 Shared01.fact364 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition248 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h622 : Nonempty (ℕ → Bool) := condition210
  let : Nonempty (ℕ → Bool) := h622
  have h623 : Nonempty ℕ := condition164
  let : Nonempty ℕ := h623
  have h621 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h621
private theorem fact249 : ¬(PreconnectedSpace (sp6)) :=
  have _h624 : Nonempty ((ℕ → Bool) × (ℕ)) := condition248
  have _h625 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact250 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h628 : Nonempty ((ℕ → Bool) × (ℕ)) := condition248
  have _h629 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact251 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic99 _ _ _ Shared00.fact193 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact249 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact253 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic101 _ _ _ Shared01.fact374 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact254 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact253 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact255 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact220 Shared01.fact385 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic101 _ _ _ Shared01.fact381 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic101 _ _ _ Shared01.fact388 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact258 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic101 _ _ _ Shared01.fact390 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact259 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic99 _ _ _ Shared00.fact206 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : ¬(DiscreteTopology (sp6)) :=
  propLogic99 _ _ _ Shared00.fact181 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact261 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic101 _ _ _ Shared01.fact382 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact262 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact263 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact249 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact264 : ¬(CompactSpace (sp6)) :=
  propLogic99 _ _ _ Shared00.fact145 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact265 : LocallyCompactSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact190 Shared01.fact365 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact266 : SigmaCompactSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact212 Shared01.fact379 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic99 _ _ _ Shared00.fact202 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic100 _ _ _ Shared00.fact183 Shared01.fact376 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h668 : Nonempty ((ℕ → Bool) × (ℕ)) := condition248
  have _h669 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition233
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact217 Shared01.fact362 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact269 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact271 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h674 : Nonempty ((ℕ → Bool) × (ℕ)) := condition248
  have _h675 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition233
  propLogic220 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact210 Shared01.fact364 Shared00.fact217 Shared01.fact362 Shared01.fact367 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact272 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact273 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic117 _ _ _ Shared00.fact204 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact274 : SecondCountableTopology (sp6) :=
  propLogic98 _ _ _ Shared00.fact207 Shared01.fact363 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact275 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic101 _ _ _ Shared01.fact372 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h686 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h681 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact274 fact275 h686
  exact h681
private theorem fact277 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact180 Shared01.fact368 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact278 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact182 Shared01.fact369 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact279 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact176 Shared01.fact370 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact280 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact221 Shared01.fact389 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact149 Shared01.fact359 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact282 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact210 Shared01.fact364 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact283 : ¬(PreconnectedSpace (sp3)) :=
  have _h700 : Nonempty TopologyByExample.MetricFan := condition211
  have _h701 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact284 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h704 : Nonempty TopologyByExample.MetricFan := condition211
  have _h705 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact285 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact167 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact286 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact283 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact287 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic101 _ _ _ Shared01.fact374 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact289 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact178 Shared01.fact385 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact290 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic101 _ _ _ Shared01.fact381 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic101 _ _ _ Shared01.fact388 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact292 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic101 _ _ _ Shared01.fact390 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact293 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic101 _ _ _ Shared01.fact387 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact294 : ¬(DiscreteTopology (sp3)) :=
  propLogic99 _ _ _ Shared02.fact163 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic101 _ _ _ Shared01.fact382 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact296 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact284 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact297 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact283 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact298 : ¬(CompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact153 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact299 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact149 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : SigmaCompactSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact173 Shared01.fact379 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact301 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact168 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic158 _ _ _ Shared02.fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact303 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h744 : Nonempty TopologyByExample.MetricFan := condition211
  have _h745 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition233
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact177 Shared01.fact362 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact304 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact305 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic183 _ _ _ _ _ _ _ Shared02.fact171 Shared01.fact363 Shared02.fact154 Shared02.fact163 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact306 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact307 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic117 _ _ _ Shared02.fact170 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact308 : SecondCountableTopology (sp3) :=
  propLogic98 _ _ _ Shared02.fact171 Shared01.fact363 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic101 _ _ _ Shared01.fact372 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h760 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h755 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact308 fact309 h760
  exact h755
private theorem fact311 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact162 Shared01.fact368 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact164 Shared01.fact369 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact313 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact160 Shared01.fact370 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact314 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact179 Shared01.fact389 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact315 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact156 Shared01.fact359 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact316 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact172 Shared01.fact364 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition317 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h775 : Nonempty ℕ := condition164
  let : Nonempty ℕ := h775
  have h774 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h774
private theorem fact318 : ¬(PreconnectedSpace (sp4)) :=
  have _h776 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition317
  have _h777 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact319 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h780 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition317
  have _h781 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition5
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact320 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic101 _ _ _ Shared01.fact366 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact321 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact322 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic101 _ _ _ Shared01.fact374 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact323 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact322 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact324 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact417 Shared01.fact385 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic101 _ _ _ Shared01.fact381 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact326 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic101 _ _ _ Shared01.fact388 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact327 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic101 _ _ _ Shared01.fact390 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact328 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic101 _ _ _ Shared01.fact387 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : ¬(DiscreteTopology (sp4)) :=
  propLogic101 _ _ _ Shared01.fact371 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact330 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic101 _ _ _ Shared01.fact382 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact331 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact332 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact318 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact333 : ¬(CompactSpace (sp4)) :=
  propLogic99 _ _ _ Shared02.fact373 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact334 : LocallyCompactSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact397 Shared01.fact365 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact335 : SigmaCompactSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact414 Shared01.fact379 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact336 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic101 _ _ _ Shared01.fact380 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact337 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic158 _ _ _ Shared02.fact394 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact338 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h820 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition317
  have _h821 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition233
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact415 Shared01.fact362 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact339 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact340 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic183 _ _ _ _ _ _ _ Shared02.fact410 Shared01.fact363 Shared02.fact405 Shared02.fact389 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact341 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact342 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic119 _ _ _ Shared01.fact384 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact343 : SecondCountableTopology (sp4) :=
  propLogic98 _ _ _ Shared02.fact410 Shared01.fact363 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact344 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic101 _ _ _ Shared01.fact372 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h836 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h831 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact343 fact344 h836
  exact h831
private theorem fact346 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact387 Shared01.fact368 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact347 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact391 Shared01.fact369 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact348 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact385 Shared01.fact370 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact349 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact419 Shared01.fact389 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact350 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact383 Shared01.fact359 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact351 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact412 Shared01.fact364 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition352 : Nonempty ℝ := by
  have h850 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h850
private theorem fact353 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h851 : Nonempty ℝ := condition352
  have _h852 : Nonempty ℝ := condition352
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact354 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h855 : Nonempty ℝ := condition352
  have _h856 : Nonempty ℝ := condition352
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact355 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact353 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact356 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ)) :=
  propLogic0 _ _ _ Shared03.fact222 Shared03.fact226 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ ℝ)))
private theorem fact357 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic61 _ _ Shared03.fact244 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact358 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic61 _ _ Shared03.fact203 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact359 : ¬(ContractibleSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact354 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact360 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic5 _ _ fact353 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact361 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic61 _ _ Shared03.fact233 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact362 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic111 _ _ Shared03.fact241 Shared03.fact241 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact363 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic111 _ _ Shared03.fact215 Shared03.fact215 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact364 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact365 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic4 _ _ fact364 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact366 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact367 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic64 _ _ Shared03.fact243 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact368 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := TopologyByExample.PolishSpaces.puncturedOpenInterval_linearlyOrderable
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact0, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact27, fact28, fact33, fact34, fact35, fact36, fact38, fact39, fact40, fact41, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact0) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact43, fact44⟩, realises10⟩
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact45, fact46, fact47, fact48, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact49, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact70, fact71, fact72, fact74, fact73, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_false fact48) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact49) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact73) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact79, fact80⟩, realises12⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact81, fact82, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact105, fact106, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact81) (dec_true fact82) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_false fact106) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact118, fact119⟩, realises14⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared00.fact240, Shared00.fact288, Shared00.fact276, fact120, fact121, Shared00.fact320, Shared00.fact319, Shared00.fact323, Shared00.fact328, Shared00.fact298, Shared00.fact259, Shared00.fact294, fact122, fact96, Shared00.fact262, Shared00.fact234, Shared00.fact268, Shared00.fact308, Shared00.fact284, Shared00.fact266, fact123, fact124, fact125, fact126, Shared00.fact296, fact127, fact37, Shared00.fact255, Shared00.fact260, Shared00.fact250, Shared00.fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared00.fact240) (dec_true Shared00.fact288) (dec_true Shared00.fact276) (dec_false fact120) (dec_false fact121) (dec_false Shared00.fact320) (dec_false Shared00.fact319) (dec_false Shared00.fact323) (dec_false Shared00.fact328) (dec_false Shared00.fact298) (dec_false Shared00.fact259) (dec_false Shared00.fact294) (dec_false fact122) (dec_true fact96) (dec_false Shared00.fact262) (dec_false Shared00.fact234) (dec_false Shared00.fact268) (dec_true Shared00.fact308) (dec_false Shared00.fact284) (dec_false Shared00.fact266) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false Shared00.fact296) (dec_false fact127) (dec_false fact37) (dec_false Shared00.fact255) (dec_false Shared00.fact260) (dec_false Shared00.fact250) (dec_false Shared00.fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared00.fact228, Shared00.fact307⟩, realises15⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact130, fact131, fact132, fact133, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact134, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact157, fact156, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact134) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_true fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact157) (dec_false fact156) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact162, fact163⟩, realises30⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact182, fact183, fact184, fact185, fact186, fact177, fact187, fact188, fact190, fact191, fact192, fact193, fact194, fact197, fact196, fact181, fact198, fact199, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact177) (dec_false fact187) (dec_false fact188) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact197) (dec_false fact196) (dec_false fact181) (dec_true fact198) (dec_true fact199) (dec_true fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact202, fact203⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared02.fact206, Shared02.fact205, Shared02.fact224, fact204, fact205, Shared02.fact226, Shared02.fact232, Shared02.fact233, Shared02.fact235, Shared02.fact229, Shared02.fact209, Shared02.fact227, Shared02.fact213, fact95, Shared02.fact212, Shared02.fact201, Shared02.fact222, Shared02.fact219, Shared02.fact225, Shared02.fact218, fact189, fact206, fact207, fact208, Shared02.fact228, fact209, Shared02.fact210, Shared02.fact208, Shared02.fact211, Shared02.fact207, Shared02.fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared02.fact206) (dec_true Shared02.fact205) (dec_true Shared02.fact224) (dec_false fact204) (dec_false fact205) (dec_false Shared02.fact226) (dec_false Shared02.fact232) (dec_false Shared02.fact233) (dec_false Shared02.fact235) (dec_false Shared02.fact229) (dec_false Shared02.fact209) (dec_false Shared02.fact227) (dec_false Shared02.fact213) (dec_true fact95) (dec_false Shared02.fact212) (dec_false Shared02.fact201) (dec_false Shared02.fact222) (dec_true Shared02.fact219) (dec_false Shared02.fact225) (dec_false Shared02.fact218) (dec_false fact189) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false Shared02.fact228) (dec_false fact209) (dec_false Shared02.fact210) (dec_false Shared02.fact208) (dec_true Shared02.fact211) (dec_true Shared02.fact207) (dec_true Shared02.fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared02.fact198, Shared02.fact230⟩, realises73⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact213, fact214, fact215, fact216, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact217, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact234, fact235, fact236, fact237, fact238, fact241, fact240, fact242, fact243, fact244, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact217) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact241) (dec_false fact240) (dec_true fact242) (dec_true fact243) (dec_true fact244) (dec_true fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact246, fact247⟩, realises107⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact249, fact250, fact251, fact252, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact253, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact276, fact275, fact277, fact278, fact279, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact253) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact276) (dec_false fact275) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_true fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact281, fact282⟩, realises112⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact283, fact284, fact285, fact286, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact287, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact310, fact309, fact311, fact312, fact313, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact287) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact310) (dec_false fact309) (dec_true fact311) (dec_true fact312) (dec_true fact313) (dec_true fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact315, fact316⟩, realises132⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact318, fact319, fact320, fact321, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact322, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact345, fact344, fact346, fact347, fact348, fact349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact322) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_true fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact345) (dec_false fact344) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_true fact349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact350, fact351⟩, realises135⟩
-- 0010000000001000110011110111111: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ))) ∧ (LocallyConnectedSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ))) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ)) ∧ (¬(ContractibleSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ))) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (LocallyCompactSpace (ℝ ⊕ ℝ)) ∧ (SigmaCompactSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ)) := ⟨fact353, fact354, Shared03.fact208, fact355, fact356, Shared03.fact226, Shared03.fact224, Shared03.fact228, Shared03.fact236, fact357, fact358, Shared03.fact212, Shared03.fact194, fact359, fact360, fact361, fact362, fact363, Shared03.fact210, Shared03.fact205, fact366, fact365, Shared03.fact184, fact364, fact367, fact368, Shared03.fact190, Shared03.fact189, Shared03.fact192, Shared03.fact187, Shared03.fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact353) (dec_false fact354) (dec_true Shared03.fact208) (dec_false fact355) (dec_false fact356) (dec_false Shared03.fact226) (dec_false Shared03.fact224) (dec_false Shared03.fact228) (dec_false Shared03.fact236) (dec_false fact357) (dec_false fact358) (dec_false Shared03.fact212) (dec_true Shared03.fact194) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact362) (dec_true fact363) (dec_false Shared03.fact210) (dec_false Shared03.fact205) (dec_true fact366) (dec_true fact365) (dec_true Shared03.fact184) (dec_true fact364) (dec_false fact367) (dec_true fact368) (dec_true Shared03.fact190) (dec_true Shared03.fact189) (dec_true Shared03.fact192) (dec_true Shared03.fact187) (dec_true Shared03.fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, ⟨Shared03.fact183, Shared03.fact218⟩, realises182⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
