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
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h8 : Nonempty (ℕ → ℝ) := condition0
  have _h9 : Nonempty unitInterval := condition1
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact4 : LocallyConnectedSpace (sp9) :=
  propLogic58 _ _ _ Shared03.fact191 Shared02.fact431 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic61 _ _ _ Shared03.fact186 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact192 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact199 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact200 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact202 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact195 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact13 : ¬(DiscreteTopology (sp9)) :=
  propLogic61 _ _ _ Shared03.fact184 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact193 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact15 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact17 : ¬(CompactSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact18 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact190 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact19 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact198 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic57 _ _ _ Shared01.fact590 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic64 _ _ _ Shared03.fact188 Shared02.fact424 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h48 : Nonempty (ℕ → ℝ) := condition0
  have _h49 : Nonempty unitInterval := condition1
  propLogic165 _ _ _ _ _ Shared03.fact190 Shared02.fact429 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic101 _ _ _ _ _ _ _ _ _ _ Shared03.fact197 Shared02.fact439 Shared03.fact187 Shared02.fact429 Shared02.fact438 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic96 _ _ _ Shared03.fact194 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact27 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  have _h60 : Nonempty unitInterval := condition1
  propLogic167 _ _ _ _ _ Shared03.fact179 Shared03.fact189 Shared02.fact402 Shared03.fact176 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic61 _ _ _ Shared03.fact185 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact29 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact183 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact30 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact182 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact181 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact32 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic61 _ _ _ Shared03.fact201 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact33 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic58 _ _ _ Shared03.fact178 Shared02.fact406 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact34 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic58 _ _ _ Shared03.fact197 Shared02.fact439 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact35 : PreconnectedSpace (Circle × Circle) :=
  propLogic65 _ _ Shared01.fact13 Shared01.fact13 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact36 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ _ Shared01.fact385 fact35 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact37 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact36 Shared03.fact10 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact38 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic65 _ _ Shared01.fact12 Shared01.fact12 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic1 _ _ _ Shared01.fact432 fact38 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact40 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact39 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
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
  propLogic50 _ _ _ Shared03.fact1 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact49 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  have _h106 : Nonempty (sp1) := condition46
  have _h107 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic56 _ _ _ Shared03.fact4 («conditional_rule.product-biconnected-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact50 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic56 _ _ _ Shared03.fact29 («conditional_rule.product-has-dispersion-point-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact51 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h112 : Nonempty (sp1) := condition46
  have _h113 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic50 _ _ _ Shared03.fact44 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact52 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h116 : Nonempty (sp1) := condition46
  have _h117 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic50 _ _ _ Shared03.fact39 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact53 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h120 : Nonempty (sp1) := condition46
  have _h121 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic50 _ _ _ Shared03.fact45 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact54 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h124 : Nonempty (sp1) := condition46
  have _h125 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic50 _ _ _ Shared03.fact46 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact55 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h128 : Nonempty (sp1) := condition46
  have _h129 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic50 _ _ _ Shared03.fact42 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : ¬(DiscreteTopology (sp1)) :=
  have _h133 : Nonempty (Circle × Circle) := condition45
  propLogic84 _ _ Shared01.fact398 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact57 : ¬(DiscreteTopology (sp0)) :=
  have _h135 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic84 _ _ fact56 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact58 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h138 : Nonempty (sp1) := condition46
  have _h139 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic56 _ _ _ Shared03.fact40 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact59 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h143 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h144 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared01.fact409 («conditional_rule.product-has-countable-dispersion-set-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact60 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h146 : Nonempty (sp1) := condition46
  have _h147 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic120 _ _ _ fact59 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact61 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact62 : ¬(ContractibleSpace (sp1)) :=
  propLogic50 _ _ _ fact61 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact63 : ¬(ContractibleSpace (sp0)) :=
  propLogic51 _ _ _ fact62 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact64 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic120 _ _ _ Shared01.fact407 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact65 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic120 _ _ _ fact64 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact66 : ¬(CompactSpace (sp1)) :=
  have _h159 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h160 : Nonempty (Circle × Circle) := condition45
  propLogic51 _ _ _ Shared01.fact372 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact67 : ¬(CompactSpace (sp0)) :=
  have _h162 : Nonempty (sp1) := condition46
  have _h163 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic51 _ _ _ fact66 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact68 : ¬(LocallyCompactSpace (sp1)) :=
  have _h167 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h168 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared01.fact419 («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact69 : ¬(LocallyCompactSpace (sp0)) :=
  have _h170 : Nonempty (sp1) := condition46
  have _h171 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic120 _ _ _ fact68 («conditional_rule.product-locally-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact70 : SigmaCompactSpace (Circle × Circle) :=
  propLogic65 _ _ Shared03.fact385 Shared03.fact385 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact71 : SigmaCompactSpace (sp1) :=
  propLogic1 _ _ _ Shared01.fact452 fact70 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact72 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact71 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact73 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic46 _ _ Shared01.fact38 Shared01.fact38 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact74 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic54 _ _ _ Shared01.fact428 fact73 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact75 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic54 _ _ _ fact74 Shared03.fact37 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact76 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic50 _ _ _ Shared03.fact30 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h190 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h191 : Nonempty (Circle × Circle) := condition45
  propLogic51 _ _ _ Shared01.fact466 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact78 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h193 : Nonempty (sp1) := condition46
  have _h194 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic51 _ _ _ fact77 («conditional_rule.product-weakly-locally-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic121 _ _ _ fact78 fact75 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact80 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact81 : SecondCountableTopology (Circle × Circle) :=
  propLogic65 _ _ Shared03.fact346 Shared03.fact346 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact82 : SecondCountableTopology (sp1) :=
  propLogic1 _ _ _ Shared01.fact446 fact81 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact83 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact82 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact84 : T2Space (Circle × Circle) :=
  propLogic65 _ _ Shared03.fact387 Shared03.fact387 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact85 : T2Space (sp1) :=
  propLogic1 _ _ _ Shared01.fact455 fact84 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact86 : T2Space (sp0) :=
  propLogic1 _ _ _ fact85 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic98 _ _ _ _ _ fact72 fact83 fact86 fact69 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact88 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact89 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h216 : Nonempty (sp1) := condition46
  have _h217 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic56 _ _ _ Shared03.fact41 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact90 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h220 : Nonempty (sp1) := condition46
  have _h221 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic238 _ _ _ _ _ Shared03.fact5 Shared03.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h225 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h226 : Nonempty (Circle × Circle) := condition45
  propLogic51 _ _ _ Shared01.fact460 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact92 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h228 : Nonempty (sp1) := condition46
  have _h229 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic124 _ _ _ fact91 Shared03.fact44 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact93 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h233 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h234 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared01.fact396 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact94 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h236 : Nonempty (sp1) := condition46
  have _h237 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic120 _ _ _ fact93 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact95 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h241 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h242 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared01.fact405 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact96 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h244 : Nonempty (sp1) := condition46
  have _h245 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic120 _ _ _ fact95 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact97 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h249 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h250 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared01.fact393 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact98 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h252 : Nonempty (sp1) := condition46
  have _h253 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic120 _ _ _ fact97 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h257 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h258 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared01.fact465 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact100 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h260 : Nonempty (sp1) := condition46
  have _h261 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic120 _ _ _ fact99 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact101 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic65 _ _ Shared03.fact338 Shared03.fact338 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact102 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic1 _ _ _ Shared01.fact379 fact101 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact102 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic65 _ _ Shared03.fact345 Shared03.fact345 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact105 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic1 _ _ _ Shared01.fact449 fact104 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact106 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact105 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact107 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic65 _ _ Shared01.fact36 Shared01.fact36 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact108 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ _ Shared01.fact424 fact107 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact109 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  have _h280 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h281 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared01.fact369 («conditional_rule.product-biconnected-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact110 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic120 _ _ _ Shared01.fact413 («conditional_rule.product-has-dispersion-point-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact111 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h286 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h287 : Nonempty (Circle × Circle) := condition45
  propLogic51 _ _ _ Shared01.fact459 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact112 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h290 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h291 : Nonempty (Circle × Circle) := condition45
  propLogic51 _ _ _ Shared01.fact463 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h294 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h295 : Nonempty (Circle × Circle) := condition45
  propLogic51 _ _ _ Shared01.fact471 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact114 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h298 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h299 : Nonempty (Circle × Circle) := condition45
  propLogic51 _ _ _ Shared01.fact438 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact115 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h302 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h303 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared01.fact434 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact116 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic51 _ _ _ Shared01.fact417 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact117 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic121 _ _ _ fact77 fact74 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact118 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact117 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact119 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic98 _ _ _ _ _ fact71 fact82 fact85 fact68 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact121 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h316 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h317 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared01.fact436 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact122 : CompactSpace (Circle × Circle) :=
  propLogic65 _ _ Shared03.fact334 Shared03.fact334 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact123 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h323 : Nonempty Circle := condition44
  have _h324 : Nonempty Circle := condition44
  propLogic283 _ _ _ Shared03.fact334 Shared03.fact366 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact124 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h326 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h327 : Nonempty (Circle × Circle) := condition45
  propLogic238 _ _ _ _ _ fact122 fact123 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact125 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h331 : Nonempty Circle := condition44
  have _h332 : Nonempty Circle := condition44
  propLogic44 _ _ Shared03.fact398 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact126 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h334 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h335 : Nonempty (Circle × Circle) := condition45
  propLogic124 _ _ _ Shared01.fact460 fact125 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition127 : Nonempty (ℕ → Bool) := by
  have h339 : Nonempty (ℕ → Bool) := inferInstance
  exact h339
private theorem fact128 : ¬(PreconnectedSpace (sp5)) :=
  have _h338 : Nonempty (Circle × Circle) := condition45
  have _h340 : Nonempty (ℕ → Bool) := condition127
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact129 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h343 : Nonempty (Circle × Circle) := condition45
  have _h344 : Nonempty (ℕ → Bool) := condition127
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact130 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact324 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact131 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact132 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact133 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic51 _ _ _ fact132 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact134 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact135 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic51 _ _ _ fact125 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact136 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h358 : Nonempty Circle := condition44
  have _h359 : Nonempty Circle := condition44
  propLogic44 _ _ Shared03.fact394 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact137 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic51 _ _ _ fact136 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact138 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h364 : Nonempty Circle := condition44
  have _h365 : Nonempty Circle := condition44
  propLogic44 _ _ Shared03.fact400 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact139 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic51 _ _ _ fact138 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact140 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h370 : Nonempty Circle := condition44
  have _h371 : Nonempty Circle := condition44
  propLogic44 _ _ Shared03.fact408 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic51 _ _ _ fact140 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact380 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact143 : ¬(DiscreteTopology (sp5)) :=
  propLogic50 _ _ _ Shared03.fact354 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact144 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h380 : Nonempty Circle := condition44
  have _h381 : Nonempty Circle := condition44
  propLogic66 _ _ Shared03.fact378 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact145 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic51 _ _ _ fact144 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact146 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact147 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact128 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact148 : CompactSpace (sp5) :=
  propLogic48 _ _ _ fact122 Shared03.fact304 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact149 : LocallyCompactSpace (Circle × Circle) :=
  propLogic65 _ _ Shared03.fact375 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact150 : LocallyCompactSpace (sp5) :=
  propLogic48 _ _ _ fact149 Shared03.fact320 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact151 : SigmaCompactSpace (sp5) :=
  propLogic48 _ _ _ fact70 Shared03.fact331 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact152 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic50 _ _ _ Shared01.fact297 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact153 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic44 _ _ Shared03.fact368 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact154 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic54 _ _ _ fact153 Shared03.fact372 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact155 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h403 : Nonempty (Circle × Circle) := condition45
  have _h404 : Nonempty (ℕ → Bool) := condition127
  propLogic222 _ _ _ fact107 Shared03.fact324 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact156 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact157 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact158 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic1 _ _ _ fact157 Shared03.fact311 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact160 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic56 _ _ _ Shared01.fact300 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact161 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ fact122 Shared03.fact304 fact123 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact162 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact163 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic51 _ _ _ fact162 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact164 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact165 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic51 _ _ _ fact164 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact166 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact167 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic48 _ _ _ fact166 Shared03.fact358 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact168 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic65 _ _ Shared03.fact348 Shared03.fact348 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact169 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic48 _ _ _ fact168 Shared03.fact350 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact170 : TopologyByExample.CountablyParacompactSpace Circle :=
  propLogic3 _ _ Shared01.fact39 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Circle)))
private theorem fact171 : NormalSpace (Circle × Circle) :=
  propLogic185 _ _ _ _ _ _ Shared03.fact334 Shared03.fact347 Shared03.fact346 Shared03.fact402 fact170 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact172 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic17 _ _ _ fact171 fact166 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact173 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic48 _ _ _ fact172 Shared03.fact406 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact174 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic48 _ _ _ fact101 Shared03.fact308 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact175 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic48 _ _ _ fact104 Shared03.fact329 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition176 : Nonempty (sp5) := by
  have h440 : Nonempty (Circle × Circle) := condition45
  let : Nonempty (Circle × Circle) := h440
  have h439 : Nonempty (sp5) := inferInstance
  exact h439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition177 : Nonempty Bool := by
  have h443 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h443
  have h442 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h443
    exact (inferInstance))
  exact h442
private theorem fact178 : ¬(PreconnectedSpace (sp3)) :=
  have _h441 : Nonempty (sp5) := condition176
  have _h444 : Nonempty Bool := condition177
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact179 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h447 : Nonempty (sp5) := condition176
  have _h448 : Nonempty Bool := condition177
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact180 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic51 _ _ _ fact130 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact182 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic51 _ _ _ fact133 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact182 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic51 _ _ _ fact135 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact185 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic51 _ _ _ fact137 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact186 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic51 _ _ _ fact139 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (Bool)))
private theorem fact187 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic51 _ _ _ fact141 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic51 _ _ _ fact142 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (Bool)))
private theorem fact189 : ¬(DiscreteTopology (sp3)) :=
  propLogic51 _ _ _ fact143 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic51 _ _ _ fact145 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (Bool)))
private theorem fact191 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact179 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact192 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact178 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact193 : CompactSpace (sp3) :=
  propLogic48 _ _ _ fact148 Shared03.fact303 («conditional_rule.sum-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact194 : LocallyCompactSpace (sp3) :=
  propLogic48 _ _ _ fact150 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact195 : SigmaCompactSpace (sp3) :=
  propLogic48 _ _ _ fact151 Shared03.fact332 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact196 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic50 _ _ _ Shared02.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact197 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic110 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact198 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h487 : Nonempty (sp5) := condition176
  have _h488 : Nonempty Bool := condition177
  propLogic149 _ _ _ fact130 Shared02.fact193 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp5)) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact198 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact200 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact158 Shared03.fact312 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp5)) (Y := (Bool)))
private theorem fact201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact199 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact202 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic56 _ _ _ Shared02.fact202 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact203 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ fact148 Shared03.fact303 fact161 («conditional_rule.sum-linearly-orderable-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact204 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic51 _ _ _ fact163 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic51 _ _ _ fact165 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (Bool)))
private theorem fact206 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic48 _ _ _ fact167 Shared02.fact182 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact207 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic48 _ _ _ fact169 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact208 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic48 _ _ _ fact173 Shared02.fact211 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic48 _ _ _ fact174 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (Bool)))
private theorem fact210 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic48 _ _ _ fact175 Shared03.fact328 («conditional_rule.sum-separable» (X := (sp5)) (Y := (Bool)))
private theorem fact211 : ¬(PreconnectedSpace (sp8)) :=
  have _h515 : Nonempty (Circle × Circle) := condition45
  have _h516 : Nonempty Bool := condition177
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact212 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h519 : Nonempty (Circle × Circle) := condition45
  have _h520 : Nonempty Bool := condition177
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact213 : LocallyConnectedSpace (sp8) :=
  propLogic58 _ _ _ fact107 Shared02.fact193 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact214 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact211 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact215 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic61 _ _ _ fact132 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact216 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact215 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact217 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ fact125 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact218 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ fact136 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact219 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic61 _ _ _ fact138 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic61 _ _ _ fact140 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact221 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h540 : Nonempty Circle := condition44
  have _h541 : Nonempty Circle := condition44
  propLogic44 _ _ Shared01.fact42 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact222 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic61 _ _ _ fact221 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact223 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h546 : Nonempty Circle := condition44
  propLogic26 _ _ Shared03.fact367 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact224 : ¬(DiscreteTopology (sp8)) :=
  propLogic61 _ _ _ fact223 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact225 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic61 _ _ _ fact144 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact226 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact227 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact211 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact228 : CompactSpace (sp8) :=
  propLogic58 _ _ _ fact122 Shared03.fact303 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact229 : LocallyCompactSpace (sp8) :=
  propLogic58 _ _ _ fact149 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact230 : SigmaCompactSpace (sp8) :=
  propLogic58 _ _ _ fact70 Shared03.fact332 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact231 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic57 _ _ _ Shared02.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact232 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic62 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact233 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h566 : Nonempty (Circle × Circle) := condition45
  have _h567 : Nonempty Bool := condition177
  propLogic170 _ _ _ _ _ fact136 Shared02.fact199 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact234 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact235 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic60 _ _ _ fact157 Shared03.fact312 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact236 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact237 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic97 _ _ _ Shared02.fact202 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact238 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic144 _ _ _ _ _ fact122 Shared03.fact303 fact123 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact239 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic61 _ _ _ fact162 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact240 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic61 _ _ _ fact164 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact241 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic58 _ _ _ fact166 Shared02.fact182 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact242 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic58 _ _ _ fact168 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact243 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic58 _ _ _ fact172 Shared02.fact211 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact244 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic58 _ _ _ fact101 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact245 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic58 _ _ _ fact104 Shared03.fact328 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact246 : ¬(PreconnectedSpace (sp7)) :=
  have _h594 : Nonempty Bool := condition177
  have _h595 : Nonempty (Circle × Circle) := condition45
  propLogic51 _ _ _ Shared03.fact323 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact247 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h598 : Nonempty Bool := condition177
  have _h599 : Nonempty (Circle × Circle) := condition45
  propLogic51 _ _ _ Shared02.fact175 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact248 : LocallyConnectedSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact193 fact107 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact249 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  have _h604 : Nonempty Bool := condition177
  have _h605 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared02.fact170 («conditional_rule.product-biconnected-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact250 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic120 _ _ _ Shared02.fact186 («conditional_rule.product-has-dispersion-point-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact251 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h610 : Nonempty Bool := condition177
  have _h611 : Nonempty (Circle × Circle) := condition45
  propLogic50 _ _ _ fact125 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact252 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h614 : Nonempty Bool := condition177
  have _h615 : Nonempty (Circle × Circle) := condition45
  propLogic50 _ _ _ fact136 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact253 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h618 : Nonempty Bool := condition177
  have _h619 : Nonempty (Circle × Circle) := condition45
  propLogic50 _ _ _ fact138 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h622 : Nonempty Bool := condition177
  have _h623 : Nonempty (Circle × Circle) := condition45
  propLogic50 _ _ _ fact140 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact255 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h626 : Nonempty Bool := condition177
  have _h627 : Nonempty (Circle × Circle) := condition45
  propLogic50 _ _ _ fact221 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact256 : ¬(DiscreteTopology (sp7)) :=
  have _h630 : Nonempty Bool := condition177
  propLogic84 _ _ fact223 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact257 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h633 : Nonempty Bool := condition177
  have _h634 : Nonempty (Circle × Circle) := condition45
  propLogic56 _ _ _ fact144 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  have _h637 : Nonempty Bool := condition177
  have _h638 : Nonempty (Circle × Circle) := condition45
  propLogic56 _ _ _ fact132 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact259 : ¬(ContractibleSpace (sp7)) :=
  propLogic51 _ _ _ Shared02.fact176 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic120 _ _ _ Shared02.fact183 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact261 : CompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact303 fact122 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact262 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact319 fact149 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact263 : SigmaCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact332 fact70 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact264 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic54 _ _ _ Shared02.fact198 fact73 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact265 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic50 _ _ _ fact153 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact266 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic65 _ _ Shared03.fact365 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact267 : TopologyByExample.HomogeneousSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact370 fact266 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact268 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact269 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact270 : TopologyByExample.BihomogeneousSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact369 fact269 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact271 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic252 _ _ _ _ _ Shared03.fact306 fact157 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact272 : TopologyByExample.AdmitsTopologicalGroupStructure (sp7) :=
  propLogic1 _ _ _ Shared03.fact315 fact268 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact273 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h667 : Nonempty Bool := condition177
  have _h668 : Nonempty (Circle × Circle) := condition45
  propLogic120 _ _ _ Shared02.fact202 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact274 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h671 : Nonempty Bool := condition177
  have _h672 : Nonempty (Circle × Circle) := condition45
  propLogic238 _ _ _ _ _ fact122 fact123 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact275 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h675 : Nonempty Bool := condition177
  have _h676 : Nonempty (Circle × Circle) := condition45
  propLogic56 _ _ _ fact162 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact276 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have _h679 : Nonempty Bool := condition177
  have _h680 : Nonempty (Circle × Circle) := condition45
  propLogic56 _ _ _ fact164 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact277 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic253 _ _ _ _ _ _ _ _ Shared03.fact306 fact166 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact278 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact180 fact168 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact279 : NormalSpace (sp7) :=
  have _h688 : Nonempty Bool := condition177
  propLogic213 _ _ _ Shared03.fact306 fact171 («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact280 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic17 _ _ _ fact279 fact277 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact307 fact101 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact282 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact328 fact104 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact283 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  have _h696 : Nonempty Circle := condition44
  have _h697 : Nonempty Circle := condition44
  propLogic66 _ _ Shared01.fact7 («conditional_rule.product-biconnected-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact284 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic66 _ _ Shared01.fact31 («conditional_rule.product-has-dispersion-point-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact285 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic66 _ _ Shared01.fact29 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact286 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h704 : Nonempty Circle := condition44
  have _h705 : Nonempty Circle := condition44
  propLogic66 _ _ Shared01.fact41 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition287 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h708 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h708
private theorem fact288 : ¬(PreconnectedSpace (sp2)) :=
  have _h709 : Nonempty TopologyByExample.OpenRigidDendrite := condition287
  have _h710 : Nonempty TopologyByExample.OpenRigidDendrite := condition287
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact289 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h713 : Nonempty TopologyByExample.OpenRigidDendrite := condition287
  have _h714 : Nonempty TopologyByExample.OpenRigidDendrite := condition287
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact290 : LocallyConnectedSpace (sp2) :=
  propLogic45 _ _ Shared01.fact182 Shared01.fact182 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact291 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact292 : T1Space (sp2) :=
  propLogic45 _ _ Shared01.fact169 Shared01.fact169 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact293 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic44 _ _ Shared01.fact186 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact294 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic21 _ _ _ fact292 fact293 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact295 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic44 _ _ Shared01.fact190 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact296 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic44 _ _ Shared01.fact191 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic44 _ _ Shared01.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact298 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic44 _ _ Shared01.fact188 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact299 : ¬(DiscreteTopology (sp2)) :=
  propLogic44 _ _ Shared01.fact176 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact300 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic44 _ _ Shared01.fact187 («conditional_rule.sum-punctiform» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact301 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic45 _ _ Shared01.fact170 Shared01.fact170 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact302 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact303 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact304 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (sp2)))
private theorem fact305 : ¬(CompactSpace (sp2)) :=
  propLogic44 _ _ Shared01.fact156 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact306 : LocallyCompactSpace (sp2) :=
  propLogic45 _ _ Shared01.fact163 Shared01.fact163 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact307 : SigmaCompactSpace (sp2) :=
  propLogic45 _ _ Shared01.fact165 Shared01.fact165 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact308 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic44 _ _ Shared01.fact185 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact309 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic46 _ _ Shared01.fact181 Shared01.fact181 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact310 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic16 _ _ _ Shared01.fact154 Shared01.fact180 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact311 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic44 _ _ fact310 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact312 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact313 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact314 : SecondCountableTopology (sp2) :=
  propLogic45 _ _ Shared01.fact161 Shared01.fact161 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact315 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic109 _ _ _ fact314 fact311 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact316 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact317 : ¬(TopologyByExample.RigidSpace (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact318 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic44 _ _ Shared01.fact174 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h771 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h768 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact314 fact318 h771
  exact h768
private theorem fact320 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic45 _ _ Shared01.fact171 Shared01.fact171 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact321 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic45 _ _ Shared01.fact172 Shared01.fact172 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact322 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic45 _ _ Shared01.fact173 Shared01.fact173 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact323 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic45 _ _ Shared01.fact192 Shared01.fact192 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic45 _ _ Shared01.fact157 Shared01.fact157 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact325 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic45 _ _ Shared01.fact189 Shared01.fact189 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact326 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact327 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact328 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact329 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact330 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact331 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition332 : Nonempty TopologyByExample.WarsawCircle := by
  have h790 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h790
private theorem fact333 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h791 : Nonempty TopologyByExample.WarsawCircle := condition332
  propLogic7 _ _ fact331 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact334 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic12 _ _ _ fact328 fact333 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact335 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact330 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact336 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact337 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h798 : Nonempty TopologyByExample.WarsawCircle := condition332
  propLogic9 _ _ _ fact336 fact331 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact338 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic225 _ _ _ _ fact329 fact335 fact337 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
private theorem fact339 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic15 _ _ _ fact329 fact333 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact340 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact341 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ fact327 fact340 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact342 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact341 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact343 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact335 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact344 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ fact327 fact343 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact345 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic10 _ _ _ fact328 fact333 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact346 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact347 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact348 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact349 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact350 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact351 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact352 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact353 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact354 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  have _h828 : Nonempty TopologyByExample.WarsawCircle := condition332
  propLogic14 _ _ fact351 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact355 : T2Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact356 : T1Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact357 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ _ _ fact327 fact356 fact333 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact358 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact359 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact360 : LindelofSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.WarsawCircle)))
private theorem fact361 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic17 _ _ _ fact349 fact360 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact362 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic2 _ _ _ _ _ _ fact348 fact361 fact327 fact352 fact330 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact363 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact364 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h847 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * -
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h846 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact327 fact330 h847
  exact h846
private theorem fact366 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact367 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ _ _ _ fact353 fact350 fact356 fact347 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact368 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact369 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact370 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.WarsawCircle)))
private theorem fact371 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic13 _ _ _ fact369 fact370 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact372 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic5 _ _ _ _ fact368 fact371 fact350 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact373 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic13 _ _ _ fact336 fact355 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact374 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic17 _ _ _ fact373 fact368 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact375 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact376 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact375 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact377 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact378 : LocallyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact379 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic3 _ _ fact378 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact380 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact381 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact380 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact382 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact383 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact382 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact384 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact383 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact385 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact386 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact387 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact388 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact387 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact389 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact386 fact388 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact390 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact391 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact392 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact391 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact393 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact394 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact395 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact396 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact397 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic284 _ _ _ _ _ _ _ fact389 fact390 fact392 fact394 fact395 fact396 (fun _ h2 _ _ _ h6 ↦ «conditional_rule.lc-noncompact-zero-dim-2nd-t1-no-iso-implies-cdh» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h2 := h2) (h6 := h6))
private theorem fact398 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact396 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact399 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic39 _ _ _ fact377 fact398 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact400 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact382 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact401 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact391 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact402 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact376 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact403 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact375 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact404 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic3 _ _ fact387 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition405 : Nonempty TopologyByExample.ClosedRealRaySums.Space := by
  have h907 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  exact h907
private theorem fact406 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  have _h908 : Nonempty TopologyByExample.ClosedRealRaySums.Space := condition405
  propLogic14 _ _ fact388 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact407 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact408 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact409 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact408 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact410 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact411 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact412 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic3 _ _ fact391 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact413 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact412 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact414 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic3 _ _ fact391 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h922 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h921 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact411 h922
    exact h921
private theorem fact416 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic33 _ _ _ _ fact392 fact415 fact414 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact417 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact385 fact388 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact418 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic43 _ _ fact396 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact419 : ¬(PreconnectedSpace (sp6)) :=
  have _h929 : Nonempty unitInterval := condition1
  have _h930 : Nonempty unitInterval := condition1
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact420 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h933 : Nonempty unitInterval := condition1
  have _h934 : Nonempty unitInterval := condition1
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact421 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact419 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact422 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic21 _ _ _ Shared02.fact443 Shared02.fact450 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact423 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic44 _ _ Shared01.fact593 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact424 : ¬(DiscreteTopology (sp6)) :=
  propLogic44 _ _ Shared02.fact448 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact425 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact420 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact426 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact419 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact427 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic44 _ _ Shared01.fact590 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact428 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic6 _ _ Shared02.fact435 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp6)))
private theorem fact429 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact430 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := TopologyByExample.PolishSpaces.twoClosedIntervals_not_cdh
private theorem fact431 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact429 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact432 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic66 _ _ Shared01.fact592 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact433 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic6 _ _ Shared02.fact433 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact434 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic6 _ _ fact433 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition435 : Nonempty ℝ := by
  have h963 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h963
private theorem fact436 : ¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h964 : Nonempty ℝ := condition435
  have _h965 : Nonempty unitInterval := condition1
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact437 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h968 : Nonempty ℝ := condition435
  have _h969 : Nonempty unitInterval := condition1
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact438 : LocallyConnectedSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact112 Shared02.fact431 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact439 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact436 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact440 : T1Space ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact174 Shared02.fact421 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact441 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact442 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogic21 _ _ _ fact440 fact441 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact443 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact444 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact140 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact445 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact446 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact128 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact447 : ¬(DiscreteTopology ((ℝ) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact99 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact448 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact123 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact449 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact172 Shared02.fact416 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact450 : ¬(ContractibleSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact437 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact451 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval))) :=
  propLogic7 _ _ fact436 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact452 : ¬(CompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact85 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact453 : LocallyCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact109 Shared02.fact429 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact454 : SigmaCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact134 Shared02.fact441 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact455 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact121 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact456 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogic64 _ _ _ Shared03.fact107 Shared02.fact424 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact457 : ¬(TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic57 _ _ _ Shared02.fact434 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact458 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact457 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact459 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact458 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact460 : SecondCountableTopology ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact117 Shared02.fact453 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact461 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic109 _ _ _ fact460 fact457 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact462 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact459 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact463 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic96 _ _ _ Shared03.fact125 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact464 : ¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder) :=
  have _h1024 : Nonempty unitInterval := condition1
  propLogic167 _ _ _ _ _ Shared03.fact96 Shared03.fact106 Shared02.fact402 Shared03.fact85 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact465 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact91 Shared02.fact408 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact466 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact170 Shared02.fact411 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact467 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact171 Shared02.fact414 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact468 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact92 Shared02.fact409 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact469 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact175 Shared02.fact455 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact470 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact88 Shared02.fact406 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact471 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact131 Shared02.fact439 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition472 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := by
  have h1043 : Nonempty (ℕ → Bool) := condition127
  let : Nonempty (ℕ → Bool) := h1043
  have h1042 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := inferInstance
  exact h1042
private theorem fact473 : ¬(PreconnectedSpace (sp4)) :=
  have _h1041 : Nonempty ℝ := condition435
  have _h1044 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition472
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact474 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h1047 : Nonempty ℝ := condition435
  have _h1048 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition472
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact475 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic61 _ _ _ Shared03.fact324 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact476 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic154 _ _ _ fact475 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact477 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact473 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact478 : T1Space ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact392 Shared02.fact421 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact479 : T1Space (sp4) :=
  propLogic153 _ _ _ Shared03.fact174 fact478 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact480 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact481 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic21 _ _ _ fact479 fact480 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact482 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact483 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact140 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact485 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact128 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact486 : ¬(DiscreteTopology (sp4)) :=
  propLogic152 _ _ _ Shared03.fact99 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact487 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact123 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact488 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact361 Shared02.fact416 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact489 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic153 _ _ _ Shared03.fact172 fact488 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact490 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact474 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact491 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact473 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact492 : ¬(CompactSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact85 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact493 : LocallyCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact320 Shared02.fact429 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact494 : LocallyCompactSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact109 fact493 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact495 : SigmaCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact331 Shared02.fact441 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact496 : SigmaCompactSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact134 fact495 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact497 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic152 _ _ _ Shared03.fact121 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact498 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic64 _ _ _ Shared03.fact372 Shared02.fact424 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact499 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic203 _ _ _ Shared03.fact107 fact498 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact500 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h1101 : Nonempty ℝ := condition435
  have _h1102 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition472
  propLogic234 _ _ _ Shared03.fact112 fact475 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact501 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact500 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact502 : SecondCountableTopology ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact382 Shared02.fact453 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact503 : SecondCountableTopology (sp4) :=
  propLogic153 _ _ _ Shared03.fact117 fact502 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact504 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic57 _ _ _ Shared02.fact434 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact505 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic154 _ _ _ fact504 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact506 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic109 _ _ _ fact503 fact505 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp4)))
private theorem fact507 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact501 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact508 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic157 _ _ _ Shared03.fact125 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact509 : CompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact304 Shared02.fact402 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact510 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h1123 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition472
  propLogic167 _ _ _ _ _ Shared03.fact96 Shared03.fact106 fact509 Shared03.fact85 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact511 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact349 Shared02.fact408 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact512 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic153 _ _ _ Shared03.fact91 fact511 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact513 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact352 Shared02.fact411 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact514 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact170 fact513 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact515 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact358 Shared02.fact414 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact516 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact171 fact515 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact517 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact350 Shared02.fact409 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact518 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact92 fact517 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact519 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact406 Shared02.fact455 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact520 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact175 fact519 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact521 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact308 Shared02.fact406 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact522 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact88 fact521 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact523 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic58 _ _ _ Shared03.fact329 Shared02.fact439 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact524 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic153 _ _ _ Shared03.fact131 fact523 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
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
theorem witness11 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact37, fact40, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact57, fact58, fact60, fact63, fact65, fact67, fact69, fact72, fact75, fact76, fact79, fact80, fact87, fact88, fact89, fact90, fact92, fact94, fact96, fact98, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact37) (dec_true fact40) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_true fact72) (dec_false fact75) (dec_false fact76) (dec_false fact79) (dec_false fact80) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact103, fact106⟩, realises11⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact36, fact39, fact108, fact109, fact110, fact91, fact111, fact112, fact113, fact114, fact56, fact115, fact59, fact62, fact64, fact66, fact68, fact71, fact74, fact116, fact117, fact118, fact119, fact120, fact121, fact124, fact126, fact93, fact95, fact97, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact36) (dec_true fact39) (dec_true fact108) (dec_false fact109) (dec_false fact110) (dec_false fact91) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact56) (dec_false fact115) (dec_false fact59) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_false fact68) (dec_true fact71) (dec_false fact74) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact124) (dec_false fact126) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact102, fact105⟩, realises13⟩
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨fact128, fact129, fact130, fact131, fact134, fact135, fact137, fact139, fact141, fact142, fact143, fact145, fact133, fact146, fact147, fact148, fact150, fact151, fact152, fact154, fact155, fact156, fact158, fact159, fact160, fact161, fact163, fact165, fact167, fact169, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact134) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact145) (dec_false fact133) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_true fact167) (dec_true fact169) (dec_true fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨fact174, fact175⟩, realises88⟩
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact178, fact179, fact180, fact181, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact182, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact182) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact209, fact210⟩, realises92⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact211, fact212, fact213, fact214, fact216, fact217, fact218, fact219, fact220, fact222, fact224, fact225, fact215, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact215) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229) (dec_true fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨fact244, fact245⟩, realises93⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact267, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_true fact267) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_true fact278) (dec_true fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact281, fact282⟩, realises98⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact35, fact38, fact107, fact283, fact284, fact125, fact136, fact138, fact140, fact221, fact223, fact144, fact132, fact61, fact285, fact122, fact149, fact70, fact73, fact153, fact266, fact269, fact157, fact268, fact286, fact123, fact162, fact164, fact166, fact168, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact35) (dec_true fact38) (dec_true fact107) (dec_false fact283) (dec_false fact284) (dec_false fact125) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact221) (dec_false fact223) (dec_false fact144) (dec_false fact132) (dec_false fact61) (dec_false fact285) (dec_true fact122) (dec_true fact149) (dec_true fact70) (dec_false fact73) (dec_false fact153) (dec_true fact266) (dec_true fact269) (dec_true fact157) (dec_true fact268) (dec_false fact286) (dec_false fact123) (dec_false fact162) (dec_false fact164) (dec_true fact166) (dec_true fact168) (dec_true fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact101, fact104⟩, realises99⟩
-- 0010000000001000110000000001111: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyConnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(ContractibleSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (SigmaCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), @OrderTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := ⟨fact288, fact289, fact290, fact291, fact294, fact293, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact304, fact305, fact306, fact307, fact308, fact309, fact312, fact313, fact315, fact316, fact317, fact319, fact318, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact294) (dec_false fact293) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact312) (dec_false fact313) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact319) (dec_false fact318) (dec_true fact320) (dec_true fact321) (dec_true fact322) (dec_true fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, ⟨fact324, fact325⟩, realises114⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact327, fact329, fact330, fact334, fact338, fact339, fact341, fact342, fact344, fact345, fact340, fact346, fact347, fact331, fact326, fact336, fact352, fact353, fact354, fact357, fact358, fact359, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact372, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact327) (dec_true fact329) (dec_false fact330) (dec_false fact334) (dec_false fact338) (dec_false fact339) (dec_false fact341) (dec_false fact342) (dec_false fact344) (dec_false fact345) (dec_false fact340) (dec_false fact346) (dec_true fact347) (dec_false fact331) (dec_true fact326) (dec_true fact336) (dec_true fact352) (dec_true fact353) (dec_false fact354) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_true fact372) (dec_true fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact348, fact361⟩, realises123⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact375, fact376, fact379, fact380, fact381, fact382, fact383, fact384, fact397, fact399, fact398, fact400, fact401, fact402, fact403, fact390, fact389, fact404, fact406, fact395, fact407, fact408, fact396, fact409, fact410, fact411, fact391, fact412, fact413, fact414, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact375) (dec_false fact376) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact397) (dec_false fact399) (dec_false fact398) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_false fact390) (dec_true fact389) (dec_true fact404) (dec_false fact406) (dec_false fact395) (dec_false fact407) (dec_false fact408) (dec_false fact396) (dec_false fact409) (dec_false fact410) (dec_true fact411) (dec_true fact391) (dec_true fact412) (dec_true fact413) (dec_true fact414) (dec_true fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact417, fact418⟩, realises161⟩
-- 0010000000001001110000000111111: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (LocallyConnectedSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(DiscreteTopology (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval)) ∧ (¬(ContractibleSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (unitInterval ⊕ unitInterval))) ∧ (CompactSpace (unitInterval ⊕ unitInterval)) ∧ (LocallyCompactSpace (unitInterval ⊕ unitInterval)) ∧ (SigmaCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval)) := ⟨fact419, fact420, Shared02.fact432, fact421, fact422, Shared02.fact450, Shared02.fact445, Shared02.fact452, Shared02.fact459, fact423, fact424, Shared02.fact437, Shared02.fact417, fact425, fact426, Shared02.fact403, Shared02.fact430, Shared02.fact442, fact427, Shared02.fact425, fact428, fact429, fact430, fact431, fact432, Shared02.fact427, Shared02.fact413, Shared02.fact412, Shared02.fact415, Shared02.fact410, Shared02.fact456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false fact419) (dec_false fact420) (dec_true Shared02.fact432) (dec_false fact421) (dec_false fact422) (dec_false Shared02.fact450) (dec_false Shared02.fact445) (dec_false Shared02.fact452) (dec_false Shared02.fact459) (dec_false fact423) (dec_false fact424) (dec_false Shared02.fact437) (dec_true Shared02.fact417) (dec_false fact425) (dec_false fact426) (dec_true Shared02.fact403) (dec_true Shared02.fact430) (dec_true Shared02.fact442) (dec_false fact427) (dec_false Shared02.fact425) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true Shared02.fact427) (dec_true Shared02.fact413) (dec_true Shared02.fact412) (dec_true Shared02.fact415) (dec_true Shared02.fact410) (dec_true Shared02.fact456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨Shared02.fact407, Shared02.fact440⟩, realises164⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared02.fact419, Shared01.fact430, Shared02.fact431, Shared01.fact410, Shared01.fact411, Shared02.fact449, Shared02.fact444, Shared02.fact451, Shared02.fact458, Shared01.fact593, Shared02.fact448, Shared02.fact436, Shared02.fact416, Shared01.fact581, Shared02.fact418, Shared02.fact402, Shared02.fact429, Shared02.fact441, Shared01.fact590, Shared02.fact424, Shared02.fact433, fact433, Shared02.fact438, fact434, Shared01.fact592, Shared02.fact426, Shared02.fact408, Shared02.fact411, Shared02.fact414, Shared02.fact409, Shared02.fact455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared02.fact419) (dec_true Shared01.fact430) (dec_true Shared02.fact431) (dec_false Shared01.fact410) (dec_false Shared01.fact411) (dec_false Shared02.fact449) (dec_false Shared02.fact444) (dec_false Shared02.fact451) (dec_false Shared02.fact458) (dec_false Shared01.fact593) (dec_false Shared02.fact448) (dec_false Shared02.fact436) (dec_true Shared02.fact416) (dec_true Shared01.fact581) (dec_true Shared02.fact418) (dec_true Shared02.fact402) (dec_true Shared02.fact429) (dec_true Shared02.fact441) (dec_false Shared01.fact590) (dec_false Shared02.fact424) (dec_false Shared02.fact433) (dec_false fact433) (dec_false Shared02.fact438) (dec_false fact434) (dec_false Shared01.fact592) (dec_true Shared02.fact426) (dec_true Shared02.fact408) (dec_true Shared02.fact411) (dec_true Shared02.fact414) (dec_true Shared02.fact409) (dec_true Shared02.fact455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared02.fact406, Shared02.fact439⟩, realises165⟩
-- 0010000000001000110000000011111: sum(real-line, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) := ⟨fact436, fact437, fact438, fact439, fact442, fact441, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact458, fact459, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((ℝ) ⊕ (unitInterval)) = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  Core.mk_realises 2080575492 (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_false fact439) (dec_false fact442) (dec_false fact441) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact458) (dec_false fact459) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_true fact466) (dec_true fact467) (dec_true fact468) (dec_true fact469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact470, fact471⟩, realises211⟩
-- 0000000000001000110000000011111: sum(real-line, sum(cantor-set, unit-interval))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) := ⟨fact473, fact474, fact476, fact477, fact481, fact480, fact482, fact483, fact484, fact485, fact486, fact487, fact489, fact490, fact491, fact492, fact494, fact496, fact497, fact499, fact500, fact501, fact506, fact507, fact508, fact510, fact512, fact514, fact516, fact518, fact520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  Core.mk_realises 2080575488 (dec_false fact473) (dec_false fact474) (dec_false fact476) (dec_false fact477) (dec_false fact481) (dec_false fact480) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_true fact494) (dec_true fact496) (dec_false fact497) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact510) (dec_true fact512) (dec_true fact514) (dec_true fact516) (dec_true fact518) (dec_true fact520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), inferInstance, ⟨fact522, fact524⟩, realises216⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
