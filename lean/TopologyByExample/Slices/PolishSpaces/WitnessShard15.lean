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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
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
import TopologyByExample.Theorems.SineCurveArcs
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp1 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)
private noncomputable abbrev sp2 := TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite
private noncomputable abbrev sp3 := ((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp4 := (ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))
private noncomputable abbrev sp5 := (Circle × Circle) ⊕ (ℕ → Bool)
private noncomputable abbrev sp6 := unitInterval ⊕ unitInterval
private noncomputable abbrev sp7 := (Bool) × (Circle × Circle)
private noncomputable abbrev sp8 := (Circle × Circle) ⊕ (Bool)
private noncomputable abbrev sp9 := (ℕ → ℝ) ⊕ (unitInterval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → ℝ) := by
  have h2 : Nonempty (ℕ → ℝ) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty unitInterval := by
  have h4 : Nonempty unitInterval := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp9)) :=
  have _h3 : Nonempty (ℕ → ℝ) := condition0
  have _h5 : Nonempty unitInterval := condition1
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h8 : Nonempty (ℕ → ℝ) := condition0
  have _h9 : Nonempty unitInterval := condition1
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact4 : LocallyConnectedSpace (sp9) :=
  propLogic44 _ _ _ Shared02.fact209 Shared02.fact421 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic36 _ _ _ Shared02.fact204 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact217 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact216 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact218 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact220 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact212 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact13 : ¬(DiscreteTopology (sp9)) :=
  propLogic36 _ _ _ Shared02.fact202 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact210 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact15 : ¬(ContractibleSpace (sp9)) :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact17 : ¬(CompactSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact192 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact18 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact208 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact19 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact215 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic27 _ _ _ Shared01.fact465 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic39 _ _ _ Shared02.fact206 Shared02.fact414 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h48 : Nonempty (ℕ → ℝ) := condition0
  have _h49 : Nonempty unitInterval := condition1
  propLogic165 _ _ _ _ _ Shared02.fact208 Shared02.fact419 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic166 _ _ _ _ _ _ _ _ _ _ Shared02.fact214 Shared02.fact429 Shared02.fact205 Shared02.fact419 Shared02.fact428 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact211 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact27 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  have _h60 : Nonempty unitInterval := condition1
  propLogic168 _ _ _ _ _ Shared02.fact195 Shared02.fact207 Shared02.fact392 Shared02.fact192 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic36 _ _ _ Shared02.fact203 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact29 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact201 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact30 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact200 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact199 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact32 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared02.fact219 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact33 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic44 _ _ _ Shared02.fact194 Shared02.fact396 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact34 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic44 _ _ _ Shared02.fact214 Shared02.fact429 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact35 : PreconnectedSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact8 Shared01.fact8 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact36 : PreconnectedSpace (sp1) :=
  propLogic12 _ _ _ Shared00.fact213 fact35 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact37 : PreconnectedSpace (sp0) :=
  propLogic12 _ _ _ fact36 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact38 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact7 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic12 _ _ _ Shared00.fact254 fact38 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact40 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic12 _ _ _ fact39 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nonempty (ℕ → unitInterval) := by
  have h91 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h93 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := by
  have h92 : Nonempty (ℕ → unitInterval) := condition41
  let : Nonempty (ℕ → unitInterval) := h92
  have h94 : Nonempty TopologyByExample.RationalTangentDisc := condition42
  let : Nonempty TopologyByExample.RationalTangentDisc := h94
  have h90 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  exact h90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty Circle := by
  have h97 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty (Circle × Circle) := by
  have h98 : Nonempty Circle := condition44
  let : Nonempty Circle := h98
  have h99 : Nonempty Circle := condition44
  let : Nonempty Circle := h99
  have h96 : Nonempty (Circle × Circle) := inferInstance
  exact h96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty (sp1) := by
  have h95 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h95
  have h100 : Nonempty (Circle × Circle) := condition45
  let : Nonempty (Circle × Circle) := h100
  have h89 : Nonempty (sp1) := inferInstance
  exact h89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition47 : Nonempty TopologyByExample.CombSpace := by
  have h102 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h102
private theorem fact48 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h101 : Nonempty (sp1) := condition46
  have _h103 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic47 _ _ _ Shared03.fact193 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact49 : ¬(DiscreteTopology (sp1)) :=
  have _h108 : Nonempty (Circle × Circle) := condition45
  propLogic34 _ _ Shared00.fact228 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact50 : ¬(Subsingleton (sp1)) :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact51 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic117 _ _ _ fact50 Shared03.fact196 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact52 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact53 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h115 : Nonempty (sp1) := condition46
  have _h116 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic47 _ _ _ Shared03.fact211 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact54 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h119 : Nonempty (sp1) := condition46
  have _h120 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic47 _ _ _ Shared03.fact206 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact55 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h123 : Nonempty (sp1) := condition46
  have _h124 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic47 _ _ _ Shared03.fact212 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h127 : Nonempty (sp1) := condition46
  have _h128 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic47 _ _ _ Shared03.fact213 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact57 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h131 : Nonempty (sp1) := condition46
  have _h132 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic47 _ _ _ Shared03.fact209 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact58 : ¬(DiscreteTopology (sp0)) :=
  have _h135 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic34 _ _ fact49 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact59 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h138 : Nonempty (sp1) := condition46
  have _h139 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic119 _ _ _ Shared03.fact207 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact60 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h143 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h144 : Nonempty (Circle × Circle) := condition45
  propLogic118 _ _ _ Shared00.fact233 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact61 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h146 : Nonempty (sp1) := condition46
  have _h147 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic118 _ _ _ fact60 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact62 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact63 : ¬(ContractibleSpace (sp1)) :=
  propLogic47 _ _ _ fact62 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact64 : ¬(ContractibleSpace (sp0)) :=
  propLogic53 _ _ _ fact63 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact65 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic118 _ _ _ Shared00.fact231 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact66 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic118 _ _ _ fact65 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact67 : ¬(CompactSpace (sp1)) :=
  have _h159 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h160 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared00.fact200 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact68 : ¬(CompactSpace (sp0)) :=
  have _h162 : Nonempty (sp1) := condition46
  have _h163 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic53 _ _ _ fact67 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact69 : ¬(LocallyCompactSpace (sp1)) :=
  have _h167 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h168 : Nonempty (Circle × Circle) := condition45
  propLogic118 _ _ _ Shared00.fact239 («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact70 : ¬(LocallyCompactSpace (sp0)) :=
  have _h170 : Nonempty (sp1) := condition46
  have _h171 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic118 _ _ _ fact69 («conditional_rule.product-locally-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact71 : SigmaCompactSpace (Circle × Circle) :=
  propLogic63 _ _ Shared02.fact379 Shared02.fact379 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact72 : SigmaCompactSpace (sp1) :=
  propLogic12 _ _ _ Shared00.fact275 fact71 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact73 : SigmaCompactSpace (sp0) :=
  propLogic12 _ _ _ fact72 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic90 _ _ Shared01.fact35 Shared01.fact35 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact75 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact250 fact74 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact76 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic66 _ _ _ fact75 Shared03.fact204 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic47 _ _ _ Shared03.fact197 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact78 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h190 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h191 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared00.fact290 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact79 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h193 : Nonempty (sp1) := condition46
  have _h194 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic53 _ _ _ fact78 («conditional_rule.product-weakly-locally-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact80 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic120 _ _ _ fact79 fact76 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact82 : SecondCountableTopology (Circle × Circle) :=
  propLogic63 _ _ Shared02.fact350 Shared02.fact350 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact83 : SecondCountableTopology (sp1) :=
  propLogic12 _ _ _ Shared00.fact269 fact82 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact84 : SecondCountableTopology (sp0) :=
  propLogic12 _ _ _ fact83 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : T2Space (Circle × Circle) :=
  propLogic63 _ _ Shared02.fact382 Shared02.fact382 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact86 : T2Space (sp1) :=
  propLogic12 _ _ _ Shared00.fact279 fact85 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact87 : T2Space (sp0) :=
  propLogic12 _ _ _ fact86 Shared03.fact185 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic86 _ _ _ _ _ fact73 fact84 fact87 fact70 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact89 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact90 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h216 : Nonempty (sp1) := condition46
  have _h217 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic119 _ _ _ Shared03.fact208 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h220 : Nonempty (sp1) := condition46
  have _h221 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic245 _ _ _ _ _ Shared03.fact170 Shared03.fact200 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h225 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h226 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared00.fact284 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact93 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h228 : Nonempty (sp1) := condition46
  have _h229 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic117 _ _ _ fact92 Shared03.fact211 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact94 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h233 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h234 : Nonempty (Circle × Circle) := condition45
  propLogic118 _ _ _ Shared00.fact224 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact95 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h236 : Nonempty (sp1) := condition46
  have _h237 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic118 _ _ _ fact94 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h241 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h242 : Nonempty (Circle × Circle) := condition45
  propLogic118 _ _ _ Shared00.fact229 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact97 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h244 : Nonempty (sp1) := condition46
  have _h245 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic118 _ _ _ fact96 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact98 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h249 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h250 : Nonempty (Circle × Circle) := condition45
  propLogic118 _ _ _ Shared00.fact221 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact99 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h252 : Nonempty (sp1) := condition46
  have _h253 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic118 _ _ _ fact98 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h257 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h258 : Nonempty (Circle × Circle) := condition45
  propLogic118 _ _ _ Shared00.fact289 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact101 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h260 : Nonempty (sp1) := condition46
  have _h261 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic118 _ _ _ fact100 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact102 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic63 _ _ Shared02.fact340 Shared02.fact340 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic12 _ _ _ Shared00.fact207 fact102 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic12 _ _ _ fact103 Shared03.fact173 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic63 _ _ Shared02.fact349 Shared02.fact349 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact106 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic12 _ _ _ Shared00.fact272 fact105 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact107 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic12 _ _ _ fact106 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact32 Shared01.fact32 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact109 : LocallyConnectedSpace (sp1) :=
  propLogic12 _ _ _ Shared00.fact246 fact108 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact110 : ¬(Subsingleton (Circle × Circle)) :=
  have _h281 : Nonempty (Circle × Circle) := condition45
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact111 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic117 _ _ _ Shared00.fact276 fact110 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact112 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ fact111 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact113 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h287 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h288 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared00.fact282 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact114 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h291 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h292 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared00.fact287 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact115 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h295 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h296 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared00.fact295 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact116 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h299 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h300 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared00.fact261 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact117 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h303 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h304 : Nonempty (Circle × Circle) := condition45
  propLogic118 _ _ _ Shared00.fact257 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact118 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic53 _ _ _ Shared00.fact237 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact119 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic120 _ _ _ fact78 fact75 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact120 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact121 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic86 _ _ _ _ _ fact72 fact83 fact86 fact69 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact122 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact123 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h317 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h318 : Nonempty (Circle × Circle) := condition45
  propLogic118 _ _ _ Shared00.fact259 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact124 : CompactSpace (Circle × Circle) :=
  propLogic63 _ _ Shared02.fact338 Shared02.fact338 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact125 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h324 : Nonempty Circle := condition44
  have _h325 : Nonempty Circle := condition44
  propLogic283 _ _ _ Shared02.fact338 Shared02.fact368 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact126 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h327 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h328 : Nonempty (Circle × Circle) := condition45
  propLogic245 _ _ _ _ _ fact124 fact125 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact127 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h332 : Nonempty Circle := condition44
  have _h333 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact43 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h335 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h336 : Nonempty (Circle × Circle) := condition45
  propLogic117 _ _ _ Shared00.fact284 fact127 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty (ℕ → Bool) := by
  have h340 : Nonempty (ℕ → Bool) := inferInstance
  exact h340
private theorem fact130 : ¬(PreconnectedSpace (sp5)) :=
  have _h339 : Nonempty (Circle × Circle) := condition45
  have _h341 : Nonempty (ℕ → Bool) := condition129
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact131 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h344 : Nonempty (Circle × Circle) := condition45
  have _h345 : Nonempty (ℕ → Bool) := condition129
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact132 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact133 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact134 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact135 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic53 _ _ _ fact134 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact136 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact137 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic53 _ _ _ fact127 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact138 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h359 : Nonempty Circle := condition44
  have _h360 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact42 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact139 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic53 _ _ _ fact138 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact140 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h365 : Nonempty Circle := condition44
  have _h366 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact44 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact141 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic53 _ _ _ fact140 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact142 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h371 : Nonempty Circle := condition44
  have _h372 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact46 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic53 _ _ _ fact142 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact144 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact151 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact145 : ¬(DiscreteTopology (sp5)) :=
  propLogic47 _ _ _ Shared03.fact118 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact146 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h381 : Nonempty Circle := condition44
  have _h382 : Nonempty Circle := condition44
  propLogic65 _ _ Shared01.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact147 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic53 _ _ _ fact146 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact148 : ¬(ContractibleSpace (sp5)) :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact149 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic3 _ _ fact130 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact150 : CompactSpace (sp5) :=
  propLogic50 _ _ _ fact124 Shared03.fact104 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact151 : LocallyCompactSpace (Circle × Circle) :=
  propLogic63 _ _ Shared02.fact372 Shared02.fact372 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact152 : LocallyCompactSpace (sp5) :=
  propLogic50 _ _ _ fact151 Shared03.fact132 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact153 : SigmaCompactSpace (sp5) :=
  propLogic50 _ _ _ fact71 Shared03.fact154 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact154 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact155 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic62 _ _ Shared02.fact370 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact156 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic66 _ _ _ fact155 Shared03.fact127 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact157 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h404 : Nonempty (Circle × Circle) := condition45
  have _h405 : Nonempty (ℕ → Bool) := condition129
  propLogic222 _ _ _ fact108 Shared03.fact133 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact158 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact159 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact160 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic12 _ _ _ fact159 Shared03.fact114 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact162 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic119 _ _ _ Shared03.fact150 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact163 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic140 _ _ _ _ _ fact124 Shared03.fact104 fact125 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact164 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact165 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic53 _ _ _ fact164 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact166 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact167 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic53 _ _ _ fact166 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact168 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact169 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic50 _ _ _ fact168 Shared03.fact119 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact170 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic63 _ _ Shared02.fact352 Shared02.fact352 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact171 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic50 _ _ _ fact170 Shared03.fact116 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact172 : TopologyByExample.CountablyParacompactSpace Circle :=
  propLogic2 _ _ Shared01.fact36 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Circle)))
private theorem fact173 : NormalSpace (Circle × Circle) :=
  propLogic186 _ _ _ _ _ _ Shared02.fact338 Shared02.fact351 Shared02.fact350 Shared02.fact386 fact172 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact174 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic11 _ _ _ fact173 fact168 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact175 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic50 _ _ _ fact174 Shared03.fact168 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact176 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic50 _ _ _ fact102 Shared03.fact100 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact177 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic50 _ _ _ fact105 Shared03.fact153 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty (sp5) := by
  have h441 : Nonempty (Circle × Circle) := condition45
  let : Nonempty (Circle × Circle) := h441
  have h440 : Nonempty (sp5) := inferInstance
  exact h440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty Bool := by
  have h444 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h444
  have h443 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h444
    exact (inferInstance))
  exact h443
private theorem fact180 : ¬(PreconnectedSpace (sp3)) :=
  have _h442 : Nonempty (sp5) := condition178
  have _h445 : Nonempty Bool := condition179
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h448 : Nonempty (sp5) := condition178
  have _h449 : Nonempty Bool := condition179
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact182 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic53 _ _ _ fact132 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact184 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic53 _ _ _ fact135 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (Bool)))
private theorem fact185 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic53 _ _ _ fact137 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact187 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic53 _ _ _ fact139 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact188 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic53 _ _ _ fact141 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (Bool)))
private theorem fact189 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic53 _ _ _ fact143 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic53 _ _ _ fact144 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (Bool)))
private theorem fact191 : ¬(DiscreteTopology (sp3)) :=
  propLogic53 _ _ _ fact145 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic53 _ _ _ fact147 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (Bool)))
private theorem fact193 : ¬(ContractibleSpace (sp3)) :=
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact194 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact195 : CompactSpace (sp3) :=
  propLogic50 _ _ _ fact150 Shared03.fact103 («conditional_rule.sum-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact196 : LocallyCompactSpace (sp3) :=
  propLogic50 _ _ _ fact152 Shared03.fact131 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact197 : SigmaCompactSpace (sp3) :=
  propLogic50 _ _ _ fact153 Shared03.fact410 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact198 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic47 _ _ _ Shared02.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact199 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic55 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact200 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h488 : Nonempty (sp5) := condition178
  have _h489 : Nonempty Bool := condition179
  propLogic149 _ _ _ fact132 Shared02.fact27 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp5)) (Y := (Bool)))
private theorem fact201 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact202 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic12 _ _ _ fact160 Shared03.fact139 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp5)) (Y := (Bool)))
private theorem fact203 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact204 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic119 _ _ _ Shared02.fact36 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact205 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic140 _ _ _ _ _ fact150 Shared03.fact103 fact163 («conditional_rule.sum-linearly-orderable-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact206 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic53 _ _ _ fact165 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic53 _ _ _ fact167 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (Bool)))
private theorem fact208 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic50 _ _ _ fact169 Shared02.fact17 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact209 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic50 _ _ _ fact171 Shared02.fact15 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact210 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic50 _ _ _ fact175 Shared02.fact45 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact211 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic50 _ _ _ fact176 Shared03.fact99 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (Bool)))
private theorem fact212 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic50 _ _ _ fact177 Shared03.fact152 («conditional_rule.sum-separable» (X := (sp5)) (Y := (Bool)))
private theorem fact213 : ¬(PreconnectedSpace (sp8)) :=
  have _h516 : Nonempty (Circle × Circle) := condition45
  have _h517 : Nonempty Bool := condition179
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact214 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h520 : Nonempty (Circle × Circle) := condition45
  have _h521 : Nonempty Bool := condition179
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact215 : LocallyConnectedSpace (sp8) :=
  propLogic44 _ _ _ fact108 Shared02.fact27 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact216 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact217 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic36 _ _ _ fact134 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact218 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic3 _ _ fact217 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact219 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic36 _ _ _ fact127 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact220 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic36 _ _ _ fact138 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact221 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic36 _ _ _ fact140 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact222 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic36 _ _ _ fact142 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact223 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h541 : Nonempty Circle := condition44
  have _h542 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact224 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic36 _ _ _ fact223 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact225 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h547 : Nonempty Circle := condition44
  propLogic40 _ _ Shared02.fact369 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact226 : ¬(DiscreteTopology (sp8)) :=
  propLogic36 _ _ _ fact225 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact227 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic36 _ _ _ fact146 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact228 : ¬(ContractibleSpace (sp8)) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact229 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact230 : CompactSpace (sp8) :=
  propLogic44 _ _ _ fact124 Shared03.fact103 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact231 : LocallyCompactSpace (sp8) :=
  propLogic44 _ _ _ fact151 Shared03.fact131 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact232 : SigmaCompactSpace (sp8) :=
  propLogic44 _ _ _ fact71 Shared03.fact410 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact233 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic27 _ _ _ Shared02.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact234 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic46 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact235 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h567 : Nonempty (Circle × Circle) := condition45
  have _h568 : Nonempty Bool := condition179
  propLogic171 _ _ _ _ _ fact138 Shared03.fact140 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact236 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact235 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact237 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic29 _ _ _ fact159 Shared03.fact139 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact238 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact239 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic35 _ _ _ Shared02.fact36 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact240 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic144 _ _ _ _ _ fact124 Shared03.fact103 fact125 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact241 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic36 _ _ _ fact164 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact242 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic36 _ _ _ fact166 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact243 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic44 _ _ _ fact168 Shared02.fact17 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact244 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic44 _ _ _ fact170 Shared02.fact15 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact245 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic44 _ _ _ fact174 Shared02.fact45 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact246 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic44 _ _ _ fact102 Shared03.fact99 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact247 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic44 _ _ _ fact105 Shared03.fact152 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact248 : ¬(PreconnectedSpace (sp7)) :=
  have _h595 : Nonempty Bool := condition179
  have _h596 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact108 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact249 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h599 : Nonempty Bool := condition179
  have _h600 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact110 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact250 : LocallyConnectedSpace (sp7) :=
  propLogic12 _ _ _ Shared02.fact27 fact108 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact251 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic117 _ _ _ Shared03.fact107 fact110 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact252 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic3 _ _ fact251 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact253 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h609 : Nonempty Bool := condition179
  have _h610 : Nonempty (Circle × Circle) := condition45
  propLogic47 _ _ _ fact127 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h613 : Nonempty Bool := condition179
  have _h614 : Nonempty (Circle × Circle) := condition45
  propLogic47 _ _ _ fact138 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact255 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h617 : Nonempty Bool := condition179
  have _h618 : Nonempty (Circle × Circle) := condition45
  propLogic47 _ _ _ fact140 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact256 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h621 : Nonempty Bool := condition179
  have _h622 : Nonempty (Circle × Circle) := condition45
  propLogic47 _ _ _ fact142 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact257 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h625 : Nonempty Bool := condition179
  have _h626 : Nonempty (Circle × Circle) := condition45
  propLogic47 _ _ _ fact223 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(DiscreteTopology (sp7)) :=
  have _h629 : Nonempty Bool := condition179
  propLogic34 _ _ fact225 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact259 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h632 : Nonempty Bool := condition179
  have _h633 : Nonempty (Circle × Circle) := condition45
  propLogic119 _ _ _ fact146 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  have _h636 : Nonempty Bool := condition179
  have _h637 : Nonempty (Circle × Circle) := condition45
  propLogic119 _ _ _ fact134 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(ContractibleSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact111 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic118 _ _ _ Shared03.fact121 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact263 : CompactSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact103 fact124 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact264 : LocallyCompactSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact131 fact151 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact265 : SigmaCompactSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact410 fact71 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact266 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact32 fact74 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact267 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic47 _ _ _ fact155 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact268 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic63 _ _ Shared02.fact367 Shared02.fact367 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact269 : TopologyByExample.HomogeneousSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact125 fact268 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact270 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact271 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic1 _ _ fact270 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact272 : TopologyByExample.BihomogeneousSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact124 fact271 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact273 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic261 _ _ _ _ _ Shared03.fact98 fact159 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact274 : TopologyByExample.AdmitsTopologicalGroupStructure (sp7) :=
  propLogic12 _ _ _ Shared03.fact120 fact270 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact275 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h666 : Nonempty Bool := condition179
  have _h667 : Nonempty (Circle × Circle) := condition45
  propLogic118 _ _ _ Shared02.fact36 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact276 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h670 : Nonempty Bool := condition179
  have _h671 : Nonempty (Circle × Circle) := condition45
  propLogic245 _ _ _ _ _ fact124 fact125 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact277 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h674 : Nonempty Bool := condition179
  have _h675 : Nonempty (Circle × Circle) := condition45
  propLogic119 _ _ _ fact164 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact278 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have _h678 : Nonempty Bool := condition179
  have _h679 : Nonempty (Circle × Circle) := condition45
  propLogic119 _ _ _ fact166 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact279 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic262 _ _ _ _ _ _ _ _ Shared03.fact98 fact168 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact280 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic12 _ _ _ Shared02.fact15 fact170 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact281 : NormalSpace (sp7) :=
  have _h687 : Nonempty Bool := condition179
  propLogic211 _ _ _ Shared03.fact98 fact173 («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact282 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic11 _ _ _ fact281 fact279 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact283 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact99 fact102 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact284 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact152 fact105 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact285 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic183 _ _ Shared01.fact25 Shared01.fact25 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact286 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact287 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic65 _ _ Shared01.fact26 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact288 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h701 : Nonempty Circle := condition44
  have _h702 : Nonempty Circle := condition44
  propLogic65 _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition289 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h705 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h705
private theorem fact290 : ¬(PreconnectedSpace (sp2)) :=
  have _h706 : Nonempty TopologyByExample.OpenRigidDendrite := condition289
  have _h707 : Nonempty TopologyByExample.OpenRigidDendrite := condition289
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact291 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h710 : Nonempty TopologyByExample.OpenRigidDendrite := condition289
  have _h711 : Nonempty TopologyByExample.OpenRigidDendrite := condition289
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact292 : LocallyConnectedSpace (sp2) :=
  propLogic88 _ _ Shared01.fact235 Shared01.fact235 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact293 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic4 _ _ fact290 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact294 : T1Space (sp2) :=
  propLogic88 _ _ Shared01.fact222 Shared01.fact222 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact295 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact239 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact296 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic0 _ _ _ fact294 fact295 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact297 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact243 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact298 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact244 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact246 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact300 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact241 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact301 : ¬(DiscreteTopology (sp2)) :=
  propLogic62 _ _ Shared01.fact229 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact302 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact240 («conditional_rule.sum-punctiform» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact303 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic88 _ _ Shared01.fact223 Shared01.fact223 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact304 : ¬(ContractibleSpace (sp2)) :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact305 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact306 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic4 _ _ fact305 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (sp2)))
private theorem fact307 : ¬(CompactSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact209 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact308 : LocallyCompactSpace (sp2) :=
  propLogic88 _ _ Shared01.fact216 Shared01.fact216 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact309 : SigmaCompactSpace (sp2) :=
  propLogic88 _ _ Shared01.fact218 Shared01.fact218 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact310 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact238 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact311 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic90 _ _ Shared01.fact234 Shared01.fact234 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact312 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic14 _ _ _ Shared01.fact207 Shared01.fact233 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact313 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic62 _ _ fact312 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact314 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact315 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact316 : SecondCountableTopology (sp2) :=
  propLogic88 _ _ Shared01.fact214 Shared01.fact214 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact317 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic96 _ _ _ fact316 fact313 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact318 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact319 : ¬(TopologyByExample.RigidSpace (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact320 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic62 _ _ Shared01.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h768 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h765 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact316 fact320 h768
  exact h765
private theorem fact322 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic88 _ _ Shared01.fact224 Shared01.fact224 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact323 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic88 _ _ Shared01.fact225 Shared01.fact225 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact324 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic88 _ _ Shared01.fact226 Shared01.fact226 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact325 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic88 _ _ Shared01.fact245 Shared01.fact245 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact326 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic88 _ _ Shared01.fact210 Shared01.fact210 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact327 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic88 _ _ Shared01.fact242 Shared01.fact242 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact328 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact329 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact330 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact331 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact332 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact333 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition334 : Nonempty TopologyByExample.WarsawCircle := by
  have h787 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h787
private theorem fact335 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h788 : Nonempty TopologyByExample.WarsawCircle := condition334
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact336 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic89 _ _ _ fact330 fact335 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact337 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact338 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact339 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h795 : Nonempty TopologyByExample.WarsawCircle := condition334
  propLogic18 _ _ _ fact338 fact333 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact340 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic228 _ _ _ _ fact331 fact337 fact339 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
private theorem fact341 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic16 _ _ _ fact331 fact335 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact342 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact343 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic18 _ _ _ fact329 fact342 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact344 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact345 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact346 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic18 _ _ _ fact329 fact345 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact347 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ _ fact330 fact335 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact348 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact341 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact349 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact350 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact351 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact350 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact352 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact353 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact354 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic12 _ _ _ fact352 fact353 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact355 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact356 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  have _h825 : Nonempty TopologyByExample.WarsawCircle := condition334
  propLogic9 _ _ fact353 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact357 : T2Space TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact358 : T1Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact357 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact359 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic15 _ _ _ _ fact329 fact358 fact335 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact360 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact361 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact362 : LindelofSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.WarsawCircle)))
private theorem fact363 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic11 _ _ _ fact351 fact362 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact364 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic97 _ _ _ _ _ _ fact350 fact363 fact329 fact354 fact332 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact365 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact366 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h844 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * -
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h843 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic89 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact329 fact332 h844
  exact h843
private theorem fact368 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact369 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic77 _ _ _ _ _ fact355 fact352 fact358 fact349 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact370 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact371 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact372 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.WarsawCircle)))
private theorem fact373 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic10 _ _ _ fact371 fact372 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact374 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic68 _ _ _ _ fact370 fact373 fact352 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact375 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic10 _ _ _ fact338 fact357 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact376 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic11 _ _ _ fact375 fact370 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact377 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact378 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact379 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact380 : LocallyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact379 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact381 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact380 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact382 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact383 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact382 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact384 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact385 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact384 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact386 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact385 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact387 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact388 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact389 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact390 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact389 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact391 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic12 _ _ _ fact388 fact390 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact392 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact393 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact394 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact395 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact396 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact397 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact398 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact399 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic284 _ _ _ _ _ _ _ fact391 fact392 fact394 fact396 fact397 fact398 (fun _ h2 _ _ _ h6 ↦ «conditional_rule.lc-noncompact-zero-dim-2nd-t1-no-iso-implies-cdh» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h2 := h2) (h6 := h6))
private theorem fact400 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact398 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact401 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic43 _ _ _ fact379 fact400 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact402 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact384 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact403 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact404 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact405 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact406 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact389 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition407 : Nonempty TopologyByExample.ClosedRealRaySums.Space := by
  have h904 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  exact h904
private theorem fact408 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  have _h905 : Nonempty TopologyByExample.ClosedRealRaySums.Space := condition407
  propLogic9 _ _ fact390 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact409 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact410 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact409 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact411 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact410 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact412 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact413 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact414 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact415 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact414 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact416 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h919 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h918 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic2 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact413 h919
    exact h918
private theorem fact418 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic17 _ _ _ _ fact394 fact417 fact416 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact419 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic12 _ _ _ fact387 fact390 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact420 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic41 _ _ fact398 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact421 : ¬(PreconnectedSpace (sp6)) :=
  have _h926 : Nonempty unitInterval := condition1
  have _h927 : Nonempty unitInterval := condition1
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact422 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h930 : Nonempty unitInterval := condition1
  have _h931 : Nonempty unitInterval := condition1
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact423 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic4 _ _ fact421 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact424 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic0 _ _ _ Shared02.fact433 Shared02.fact440 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact425 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic62 _ _ Shared01.fact468 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact426 : ¬(DiscreteTopology (sp6)) :=
  propLogic62 _ _ Shared02.fact438 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact427 : ¬(ContractibleSpace (sp6)) :=
  propLogic4 _ _ fact422 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact428 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact429 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic62 _ _ Shared01.fact465 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact430 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic4 _ _ Shared02.fact425 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp6)))
private theorem fact431 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact430 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact432 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := TopologyByExample.PolishSpaces.twoClosedIntervals_not_cdh
private theorem fact433 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact431 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact434 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic65 _ _ Shared01.fact467 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact435 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic94 _ _ _ Shared02.fact436 Shared02.fact438 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact436 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic3 _ _ fact435 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact437 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic4 _ _ Shared02.fact423 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact438 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic4 _ _ fact437 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition439 : Nonempty ℝ := by
  have h964 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h964
private theorem fact440 : ¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h965 : Nonempty ℝ := condition439
  have _h966 : Nonempty unitInterval := condition1
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact441 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h969 : Nonempty ℝ := condition439
  have _h970 : Nonempty unitInterval := condition1
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact442 : LocallyConnectedSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact344 Shared02.fact421 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact443 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact440 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact444 : T1Space ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact356 Shared02.fact411 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact445 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact358 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact446 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogic0 _ _ _ fact444 fact445 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact447 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact357 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact448 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact359 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact449 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact361 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact450 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact349 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact451 : ¬(DiscreteTopology ((ℝ) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact336 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact452 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact346 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact453 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact338 Shared02.fact406 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact454 : ¬(ContractibleSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact441 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact455 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval))) :=
  propLogic3 _ _ fact440 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact456 : ¬(CompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact321 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact457 : LocallyCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact342 Shared02.fact419 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact458 : SigmaCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact353 Shared02.fact431 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact459 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact345 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact460 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogic39 _ _ _ Shared03.fact340 Shared02.fact414 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact461 : ¬(TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic27 _ _ _ Shared02.fact424 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact462 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact461 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact463 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact462 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact464 : SecondCountableTopology ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact350 Shared02.fact443 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact465 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic96 _ _ _ fact464 fact461 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact466 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact463 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact467 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic31 _ _ _ Shared03.fact348 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact468 : ¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder) :=
  have _h1025 : Nonempty unitInterval := condition1
  propLogic168 _ _ _ _ _ Shared03.fact327 Shared03.fact339 Shared02.fact392 Shared03.fact321 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact469 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact329 Shared02.fact398 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact470 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact332 Shared02.fact401 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact471 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact337 Shared02.fact404 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact472 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact330 Shared02.fact399 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact473 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact360 Shared02.fact445 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact474 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact322 Shared02.fact396 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact475 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact351 Shared02.fact429 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition476 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := by
  have h1044 : Nonempty (ℕ → Bool) := condition129
  let : Nonempty (ℕ → Bool) := h1044
  have h1043 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := inferInstance
  exact h1043
private theorem fact477 : ¬(PreconnectedSpace (sp4)) :=
  have _h1042 : Nonempty ℝ := condition439
  have _h1045 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition476
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact478 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h1048 : Nonempty ℝ := condition439
  have _h1049 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition476
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact479 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic36 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact480 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic154 _ _ _ fact479 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact481 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic4 _ _ fact477 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact482 : T1Space ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact160 Shared02.fact411 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact483 : T1Space (sp4) :=
  propLogic153 _ _ _ Shared03.fact356 fact482 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact484 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact358 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact485 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact483 fact484 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact486 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact357 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact487 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact359 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact488 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact361 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact489 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact349 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact490 : ¬(DiscreteTopology (sp4)) :=
  propLogic152 _ _ _ Shared03.fact336 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact491 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact346 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact492 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact123 Shared02.fact406 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact493 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic153 _ _ _ Shared03.fact338 fact492 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact494 : ¬(ContractibleSpace (sp4)) :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact495 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic3 _ _ fact477 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact496 : ¬(CompactSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact321 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact497 : LocallyCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact132 Shared02.fact419 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact498 : LocallyCompactSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact342 fact497 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact499 : SigmaCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact154 Shared02.fact431 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact500 : SigmaCompactSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact353 fact499 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact501 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact345 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact502 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic39 _ _ _ Shared03.fact127 Shared02.fact414 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact503 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic201 _ _ _ Shared03.fact340 fact502 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact504 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h1102 : Nonempty ℝ := condition439
  have _h1103 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition476
  propLogic240 _ _ _ Shared03.fact344 fact479 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact505 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact504 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact506 : SecondCountableTopology ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact149 Shared02.fact443 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact507 : SecondCountableTopology (sp4) :=
  propLogic153 _ _ _ Shared03.fact350 fact506 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact508 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic27 _ _ _ Shared02.fact424 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact509 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic154 _ _ _ fact508 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact510 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic96 _ _ _ fact507 fact509 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp4)))
private theorem fact511 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact505 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact512 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic157 _ _ _ Shared03.fact348 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact513 : CompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact104 Shared02.fact392 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact514 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h1124 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition476
  propLogic168 _ _ _ _ _ Shared03.fact327 Shared03.fact339 fact513 Shared03.fact321 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact515 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact115 Shared02.fact398 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact516 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic153 _ _ _ Shared03.fact329 fact515 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact517 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact117 Shared02.fact401 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact518 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact332 fact517 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact519 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact119 Shared02.fact404 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact520 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact337 fact519 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact521 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact116 Shared02.fact399 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact522 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact330 fact521 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact523 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact168 Shared02.fact445 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact524 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact360 fact523 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact525 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact100 Shared02.fact396 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact526 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact322 fact525 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact527 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic44 _ _ _ Shared03.fact153 Shared02.fact429 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact528 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact351 fact527 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
-- 0010000000000000000000000000000: sum(real-power, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (unitInterval)), @OrderTopology ((ℕ → ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) := ⟨fact2, fact3, fact4, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact6, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((ℕ → ℝ) ⊕ (unitInterval)) = (fun i ↦ (4 : Nat).testBit i.val) :=
  Core.mk_realises 4 (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact6) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact33, fact34⟩, realises3⟩
-- 1100000000000000010000000000000: product(product(product(hilbert-cube, rational-tangent-disc), torus), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact37, fact40, fact48, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact61, fact64, fact66, fact68, fact70, fact73, fact76, fact77, fact80, fact81, fact88, fact89, fact90, fact91, fact93, fact95, fact97, fact99, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact37) (dec_true fact40) (dec_false fact48) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact64) (dec_false fact66) (dec_false fact68) (dec_false fact70) (dec_true fact73) (dec_false fact76) (dec_false fact77) (dec_false fact80) (dec_false fact81) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact104, fact107⟩, realises11⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact36, fact39, fact109, fact111, fact112, fact92, fact113, fact114, fact115, fact116, fact49, fact117, fact60, fact63, fact65, fact67, fact69, fact72, fact75, fact118, fact119, fact120, fact121, fact122, fact123, fact126, fact128, fact94, fact96, fact98, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact36) (dec_true fact39) (dec_true fact109) (dec_false fact111) (dec_false fact112) (dec_false fact92) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact49) (dec_false fact117) (dec_false fact60) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_true fact72) (dec_false fact75) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact126) (dec_false fact128) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact103, fact106⟩, realises13⟩
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨fact130, fact131, fact132, fact133, fact136, fact137, fact139, fact141, fact143, fact144, fact145, fact147, fact135, fact148, fact149, fact150, fact152, fact153, fact154, fact156, fact157, fact158, fact160, fact161, fact162, fact163, fact165, fact167, fact169, fact171, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact136) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact147) (dec_false fact135) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_true fact152) (dec_true fact153) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_true fact169) (dec_true fact171) (dec_true fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨fact176, fact177⟩, realises88⟩
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact180, fact181, fact182, fact183, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact184, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact184) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_true fact209) (dec_true fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact211, fact212⟩, realises92⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact213, fact214, fact215, fact216, fact218, fact219, fact220, fact221, fact222, fact224, fact226, fact227, fact217, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact224) (dec_false fact226) (dec_false fact227) (dec_false fact217) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_true fact231) (dec_true fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_true fact244) (dec_true fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨fact246, fact247⟩, realises93⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact269, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_true fact269) (dec_true fact272) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_true fact280) (dec_true fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact283, fact284⟩, realises98⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact35, fact38, fact108, fact285, fact286, fact127, fact138, fact140, fact142, fact223, fact225, fact146, fact134, fact62, fact287, fact124, fact151, fact71, fact74, fact155, fact268, fact271, fact159, fact270, fact288, fact125, fact164, fact166, fact168, fact170, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact35) (dec_true fact38) (dec_true fact108) (dec_false fact285) (dec_false fact286) (dec_false fact127) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact223) (dec_false fact225) (dec_false fact146) (dec_false fact134) (dec_false fact62) (dec_false fact287) (dec_true fact124) (dec_true fact151) (dec_true fact71) (dec_false fact74) (dec_false fact155) (dec_true fact268) (dec_true fact271) (dec_true fact159) (dec_true fact270) (dec_false fact288) (dec_false fact125) (dec_false fact164) (dec_false fact166) (dec_true fact168) (dec_true fact170) (dec_true fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact102, fact105⟩, realises99⟩
-- 0010000000001000110000000001111: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyConnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(ContractibleSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (SigmaCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), @OrderTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := ⟨fact290, fact291, fact292, fact293, fact296, fact295, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact306, fact307, fact308, fact309, fact310, fact311, fact314, fact315, fact317, fact318, fact319, fact321, fact320, fact322, fact323, fact324, fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact296) (dec_false fact295) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact314) (dec_false fact315) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact321) (dec_false fact320) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, ⟨fact326, fact327⟩, realises114⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact329, fact331, fact332, fact336, fact340, fact341, fact343, fact344, fact346, fact347, fact342, fact348, fact349, fact333, fact328, fact338, fact354, fact355, fact356, fact359, fact360, fact361, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact374, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact329) (dec_true fact331) (dec_false fact332) (dec_false fact336) (dec_false fact340) (dec_false fact341) (dec_false fact343) (dec_false fact344) (dec_false fact346) (dec_false fact347) (dec_false fact342) (dec_false fact348) (dec_true fact349) (dec_false fact333) (dec_true fact328) (dec_true fact338) (dec_true fact354) (dec_true fact355) (dec_false fact356) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_true fact370) (dec_true fact374) (dec_true fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact350, fact363⟩, realises123⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact377, fact378, fact381, fact382, fact383, fact384, fact385, fact386, fact399, fact401, fact400, fact402, fact403, fact404, fact405, fact392, fact391, fact406, fact408, fact397, fact409, fact410, fact398, fact411, fact412, fact413, fact393, fact414, fact415, fact416, fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact377) (dec_false fact378) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact399) (dec_false fact401) (dec_false fact400) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_false fact392) (dec_true fact391) (dec_true fact406) (dec_false fact408) (dec_false fact397) (dec_false fact409) (dec_false fact410) (dec_false fact398) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_true fact393) (dec_true fact414) (dec_true fact415) (dec_true fact416) (dec_true fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact419, fact420⟩, realises161⟩
-- 0010000000001001110000000111111: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (LocallyConnectedSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(DiscreteTopology (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval)) ∧ (¬(ContractibleSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (unitInterval ⊕ unitInterval))) ∧ (CompactSpace (unitInterval ⊕ unitInterval)) ∧ (LocallyCompactSpace (unitInterval ⊕ unitInterval)) ∧ (SigmaCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval)) := ⟨fact421, fact422, Shared02.fact422, fact423, fact424, Shared02.fact440, Shared02.fact435, Shared02.fact442, Shared02.fact449, fact425, fact426, Shared02.fact427, Shared02.fact407, fact427, fact428, Shared02.fact393, Shared02.fact420, Shared02.fact432, fact429, Shared02.fact415, fact430, fact431, fact432, fact433, fact434, Shared02.fact417, Shared02.fact403, Shared02.fact402, Shared02.fact405, Shared02.fact400, Shared02.fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false fact421) (dec_false fact422) (dec_true Shared02.fact422) (dec_false fact423) (dec_false fact424) (dec_false Shared02.fact440) (dec_false Shared02.fact435) (dec_false Shared02.fact442) (dec_false Shared02.fact449) (dec_false fact425) (dec_false fact426) (dec_false Shared02.fact427) (dec_true Shared02.fact407) (dec_false fact427) (dec_false fact428) (dec_true Shared02.fact393) (dec_true Shared02.fact420) (dec_true Shared02.fact432) (dec_false fact429) (dec_false Shared02.fact415) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true Shared02.fact417) (dec_true Shared02.fact403) (dec_true Shared02.fact402) (dec_true Shared02.fact405) (dec_true Shared02.fact400) (dec_true Shared02.fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨Shared02.fact397, Shared02.fact430⟩, realises164⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared02.fact409, Shared01.fact122, Shared02.fact421, fact435, fact436, Shared02.fact439, Shared02.fact434, Shared02.fact441, Shared02.fact448, Shared01.fact468, Shared02.fact438, Shared02.fact426, Shared02.fact406, Shared01.fact457, Shared02.fact408, Shared02.fact392, Shared02.fact419, Shared02.fact431, Shared01.fact465, Shared02.fact414, Shared02.fact423, fact437, Shared02.fact428, fact438, Shared01.fact467, Shared02.fact416, Shared02.fact398, Shared02.fact401, Shared02.fact404, Shared02.fact399, Shared02.fact445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared02.fact409) (dec_true Shared01.fact122) (dec_true Shared02.fact421) (dec_false fact435) (dec_false fact436) (dec_false Shared02.fact439) (dec_false Shared02.fact434) (dec_false Shared02.fact441) (dec_false Shared02.fact448) (dec_false Shared01.fact468) (dec_false Shared02.fact438) (dec_false Shared02.fact426) (dec_true Shared02.fact406) (dec_true Shared01.fact457) (dec_true Shared02.fact408) (dec_true Shared02.fact392) (dec_true Shared02.fact419) (dec_true Shared02.fact431) (dec_false Shared01.fact465) (dec_false Shared02.fact414) (dec_false Shared02.fact423) (dec_false fact437) (dec_false Shared02.fact428) (dec_false fact438) (dec_false Shared01.fact467) (dec_true Shared02.fact416) (dec_true Shared02.fact398) (dec_true Shared02.fact401) (dec_true Shared02.fact404) (dec_true Shared02.fact399) (dec_true Shared02.fact445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared02.fact396, Shared02.fact429⟩, realises165⟩
-- 0010000000001000110000000011111: sum(real-line, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) := ⟨fact440, fact441, fact442, fact443, fact446, fact445, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact462, fact463, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((ℝ) ⊕ (unitInterval)) = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  Core.mk_realises 2080575492 (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact443) (dec_false fact446) (dec_false fact445) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_false fact462) (dec_false fact463) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_true fact470) (dec_true fact471) (dec_true fact472) (dec_true fact473)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact474, fact475⟩, realises211⟩
-- 0000000000001000110000000011111: sum(real-line, sum(cantor-set, unit-interval))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) := ⟨fact477, fact478, fact480, fact481, fact485, fact484, fact486, fact487, fact488, fact489, fact490, fact491, fact493, fact494, fact495, fact496, fact498, fact500, fact501, fact503, fact504, fact505, fact510, fact511, fact512, fact514, fact516, fact518, fact520, fact522, fact524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  Core.mk_realises 2080575488 (dec_false fact477) (dec_false fact478) (dec_false fact480) (dec_false fact481) (dec_false fact485) (dec_false fact484) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact498) (dec_true fact500) (dec_false fact501) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact514) (dec_true fact516) (dec_true fact518) (dec_true fact520) (dec_true fact522) (dec_true fact524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), inferInstance, ⟨fact526, fact528⟩, realises216⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
