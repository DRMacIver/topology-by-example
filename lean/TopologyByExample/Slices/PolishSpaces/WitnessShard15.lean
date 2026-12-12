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
import TopologyByExample.Theorems.EuclideanEmbedding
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
import TopologyByExample.Theorems.LocalOrder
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
import TopologyByExample.Theorems.UniqueSequentialLimits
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
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h8 : Nonempty (ℕ → ℝ) := condition0
  have _h9 : Nonempty unitInterval := condition1
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact4 : LocallyConnectedSpace (sp9) :=
  propLogic35 _ _ _ Shared01.fact321 Shared03.fact377 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic41 _ _ _ Shared01.fact316 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact322 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact329 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact330 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact332 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact325 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact13 : ¬(DiscreteTopology (sp9)) :=
  propLogic41 _ _ _ Shared01.fact314 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact323 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact15 : ¬(ContractibleSpace (sp9)) :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact17 : ¬(CompactSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact306 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact18 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact320 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact19 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact328 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic42 _ _ _ Shared03.fact539 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic37 _ _ _ Shared01.fact318 Shared03.fact535 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h48 : Nonempty (ℕ → ℝ) := condition0
  have _h49 : Nonempty unitInterval := condition1
  propLogic281 _ _ _ _ _ Shared01.fact320 Shared03.fact537 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic120 _ _ _ _ _ _ _ _ _ _ Shared01.fact327 Shared03.fact404 Shared01.fact317 Shared03.fact537 Shared03.fact349 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic116 _ _ _ Shared01.fact324 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact27 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  have _h60 : Nonempty unitInterval := condition1
  propLogic169 _ _ _ _ _ Shared01.fact309 Shared01.fact319 Shared03.fact328 Shared01.fact306 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic41 _ _ _ Shared01.fact315 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact29 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact313 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact30 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact312 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact311 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact32 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact331 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact33 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic35 _ _ _ Shared01.fact308 Shared03.fact330 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact34 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic35 _ _ _ Shared01.fact327 Shared03.fact404 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact35 : PreconnectedSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact81 Shared01.fact81 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact36 : PreconnectedSpace (sp1) :=
  propLogic12 _ _ _ Shared03.fact345 fact35 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact37 : PreconnectedSpace (sp0) :=
  propLogic12 _ _ _ fact36 Shared03.fact219 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact38 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact80 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic12 _ _ _ Shared03.fact391 fact38 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact40 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic12 _ _ _ fact39 Shared02.fact36 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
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
  propLogic44 _ _ _ Shared03.fact220 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact49 : ¬(DiscreteTopology (sp1)) :=
  have _h108 : Nonempty (Circle × Circle) := condition45
  propLogic114 _ _ Shared03.fact360 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact50 : ¬(Subsingleton (sp1)) :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact51 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic122 _ _ _ fact50 Shared02.fact28 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact52 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact53 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h115 : Nonempty (sp1) := condition46
  have _h116 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic44 _ _ _ Shared02.fact42 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact54 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h119 : Nonempty (sp1) := condition46
  have _h120 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic44 _ _ _ Shared03.fact222 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact55 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h123 : Nonempty (sp1) := condition46
  have _h124 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic44 _ _ _ Shared02.fact43 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h127 : Nonempty (sp1) := condition46
  have _h128 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic44 _ _ _ Shared02.fact44 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact57 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h131 : Nonempty (sp1) := condition46
  have _h132 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic44 _ _ _ Shared02.fact40 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact58 : ¬(DiscreteTopology (sp0)) :=
  have _h135 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic114 _ _ fact49 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact59 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h138 : Nonempty (sp1) := condition46
  have _h139 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic101 _ _ _ Shared02.fact38 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact60 : LocallyCompactSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact103 Shared01.fact103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact61 : TopologyByExample.KCSpace Circle :=
  propLogic2 _ _ Shared01.fact105 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
private theorem fact62 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
private theorem fact63 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic63 _ _ fact62 fact62 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (Circle)) (Y := (Circle)))
private theorem fact64 : BaireSpace (sp1) :=
  have _h151 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h152 : Nonempty (Circle × Circle) := condition45
  propLogic282 _ _ _ _ _ _ _ Shared03.fact334 fact60 fact63 («conditional_rule.product-baire-transfers» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact65 : T1Space (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact113 Shared01.fact113 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact66 : T1Space (sp1) :=
  propLogic12 _ _ _ Shared03.fact417 fact65 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact67 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic53 _ _ _ Shared03.fact373 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact68 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h160 : Nonempty (sp1) := condition46
  have _h161 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ _ _ fact64 fact66 fact67 Shared03.fact222 («conditional_rule.product-cds-polish-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact69 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact70 : ¬(ContractibleSpace (sp1)) :=
  propLogic44 _ _ _ fact69 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact71 : ¬(ContractibleSpace (sp0)) :=
  propLogic53 _ _ _ fact70 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact72 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic123 _ _ _ Shared03.fact369 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact73 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic123 _ _ _ fact72 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(CompactSpace (sp1)) :=
  have _h173 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h174 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact339 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact75 : ¬(CompactSpace (sp0)) :=
  have _h176 : Nonempty (sp1) := condition46
  have _h177 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic53 _ _ _ fact74 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact76 : ¬(LocallyCompactSpace (sp1)) :=
  have _h181 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h182 : Nonempty (Circle × Circle) := condition45
  propLogic123 _ _ _ Shared03.fact375 («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact77 : ¬(LocallyCompactSpace (sp0)) :=
  have _h184 : Nonempty (sp1) := condition46
  have _h185 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic123 _ _ _ fact76 («conditional_rule.product-locally-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact78 : SigmaCompactSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact112 Shared01.fact112 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact79 : SigmaCompactSpace (sp1) :=
  propLogic12 _ _ _ Shared03.fact410 fact78 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact80 : SigmaCompactSpace (sp0) :=
  propLogic12 _ _ _ fact79 Shared03.fact188 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact81 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic68 _ _ Shared01.fact107 Shared01.fact107 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact82 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic94 _ _ _ Shared03.fact387 fact81 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact83 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic94 _ _ _ fact82 Shared02.fact35 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact84 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic44 _ _ _ Shared02.fact29 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h204 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h205 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact429 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact86 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h207 : Nonempty (sp1) := condition46
  have _h208 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic53 _ _ _ fact85 («conditional_rule.product-weakly-locally-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic125 _ _ _ fact86 fact83 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact88 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact89 : SecondCountableTopology (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact88 Shared01.fact88 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact90 : SecondCountableTopology (sp1) :=
  propLogic12 _ _ _ Shared03.fact403 fact89 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact91 : SecondCountableTopology (sp0) :=
  propLogic12 _ _ _ fact90 Shared03.fact197 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact92 : T2Space (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact105 Shared01.fact105 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact93 : T2Space (sp1) :=
  propLogic12 _ _ _ Shared03.fact418 fact92 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact94 : T2Space (sp0) :=
  propLogic12 _ _ _ fact93 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact95 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic118 _ _ _ _ _ fact80 fact91 fact94 fact77 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact96 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact97 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h230 : Nonempty (sp1) := condition46
  have _h231 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic101 _ _ _ Shared02.fact39 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact98 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h234 : Nonempty (sp1) := condition46
  have _h235 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic241 _ _ _ _ _ Shared03.fact182 Shared02.fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h239 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h240 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact423 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact100 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h242 : Nonempty (sp1) := condition46
  have _h243 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic122 _ _ _ fact99 Shared02.fact42 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact101 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h247 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h248 : Nonempty (Circle × Circle) := condition45
  propLogic123 _ _ _ Shared03.fact356 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact102 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h250 : Nonempty (sp1) := condition46
  have _h251 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic123 _ _ _ fact101 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact103 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h255 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h256 : Nonempty (Circle × Circle) := condition45
  propLogic123 _ _ _ Shared03.fact367 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact104 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h258 : Nonempty (sp1) := condition46
  have _h259 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic123 _ _ _ fact103 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h263 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h264 : Nonempty (Circle × Circle) := condition45
  propLogic123 _ _ _ Shared03.fact353 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact106 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h266 : Nonempty (sp1) := condition46
  have _h267 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic123 _ _ _ fact105 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact107 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h271 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h272 : Nonempty (Circle × Circle) := condition45
  propLogic123 _ _ _ Shared03.fact428 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact108 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h274 : Nonempty (sp1) := condition46
  have _h275 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic123 _ _ _ fact107 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact79 Shared01.fact79 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact110 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic12 _ _ _ Shared03.fact333 fact109 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact111 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic12 _ _ _ fact110 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact112 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact87 Shared01.fact87 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact113 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic12 _ _ _ Shared03.fact408 fact112 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact114 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic12 _ _ _ fact113 Shared03.fact245 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact115 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact104 Shared01.fact104 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact116 : LocallyConnectedSpace (sp1) :=
  propLogic12 _ _ _ Shared03.fact380 fact115 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact117 : ¬(Subsingleton (Circle × Circle)) :=
  have _h295 : Nonempty (Circle × Circle) := condition45
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact118 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic122 _ _ _ Shared03.fact411 fact117 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact119 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact120 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h301 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h302 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact422 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact121 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h305 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h306 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact426 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h309 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h310 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact433 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact123 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h313 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h314 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact397 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact124 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h317 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h318 : Nonempty (Circle × Circle) := condition45
  propLogic123 _ _ _ Shared03.fact393 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact125 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h322 : Nonempty Circle := condition44
  have _h323 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact114 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact126 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h325 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h326 : Nonempty (Circle × Circle) := condition45
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact334 Shared03.fact417 Shared03.fact373 fact125 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic125 _ _ _ fact85 fact82 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact128 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic118 _ _ _ _ _ fact79 fact90 fact93 fact76 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact130 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact131 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h337 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h338 : Nonempty (Circle × Circle) := condition45
  propLogic123 _ _ _ Shared03.fact395 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact132 : CompactSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact72 Shared01.fact72 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact133 : ¬(TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := TopologyByExample.LocalOrder.torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := by
  have h344 : (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := by
    clear * -
    let X : Type _ := Circle × Circle
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
  have h343 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := propLogic4 (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) fact133 h344
  exact h343
private theorem fact135 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h345 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h346 : Nonempty (Circle × Circle) := condition45
  propLogic241 _ _ _ _ _ fact132 fact134 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact136 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h350 : Nonempty Circle := condition44
  have _h351 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact115 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact137 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h353 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h354 : Nonempty (Circle × Circle) := condition45
  propLogic122 _ _ _ Shared03.fact423 fact136 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition138 : Nonempty (ℕ → Bool) := by
  have h358 : Nonempty (ℕ → Bool) := inferInstance
  exact h358
private theorem fact139 : ¬(PreconnectedSpace (sp5)) :=
  have _h357 : Nonempty (Circle × Circle) := condition45
  have _h359 : Nonempty (ℕ → Bool) := condition138
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact140 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h362 : Nonempty (Circle × Circle) := condition45
  have _h363 : Nonempty (ℕ → Bool) := condition138
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact141 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact277 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact142 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact143 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact144 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic53 _ _ _ fact143 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact145 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic3 _ _ fact144 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic53 _ _ _ fact136 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact147 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic53 _ _ _ fact125 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact148 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h379 : Nonempty Circle := condition44
  have _h380 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact116 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact149 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic53 _ _ _ fact148 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact150 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h385 : Nonempty Circle := condition44
  have _h386 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact118 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic53 _ _ _ fact150 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact152 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact290 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact153 : ¬(DiscreteTopology (sp5)) :=
  propLogic44 _ _ _ Shared03.fact216 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact154 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h395 : Nonempty Circle := condition44
  have _h396 : Nonempty Circle := condition44
  propLogic66 _ _ Shared01.fact109 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact155 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic53 _ _ _ fact154 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact156 : ¬(ContractibleSpace (sp5)) :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact157 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact158 : CompactSpace (sp5) :=
  propLogic49 _ _ _ fact132 Shared03.fact202 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact159 : LocallyCompactSpace (sp5) :=
  propLogic49 _ _ _ fact60 Shared03.fact229 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact160 : SigmaCompactSpace (sp5) :=
  propLogic49 _ _ _ fact78 Shared03.fact247 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact161 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact283 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact162 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic62 _ _ Shared01.fact101 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact163 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic94 _ _ _ fact162 Shared03.fact217 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact164 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h416 : Nonempty (Circle × Circle) := condition45
  have _h417 : Nonempty (ℕ → Bool) := condition138
  propLogic224 _ _ _ fact115 Shared03.fact277 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact165 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact166 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact167 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic12 _ _ _ fact166 Shared03.fact256 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact168 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact169 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic101 _ _ _ Shared03.fact288 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact170 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic95 _ _ _ _ _ fact132 Shared03.fact202 fact134 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact171 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact172 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic53 _ _ _ fact171 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact173 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact174 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic53 _ _ _ fact173 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact175 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact176 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic49 _ _ _ fact175 Shared02.fact453 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact177 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact89 Shared01.fact89 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact178 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic49 _ _ _ fact177 Shared03.fact187 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact179 : TopologyByExample.CountablyParacompactSpace Circle :=
  propLogic2 _ _ Shared01.fact108 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Circle)))
private theorem fact180 : NormalSpace (Circle × Circle) :=
  propLogic189 _ _ _ _ _ _ Shared01.fact72 Shared01.fact75 Shared01.fact88 Shared01.fact106 fact179 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact181 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic11 _ _ _ fact180 fact175 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact182 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic49 _ _ _ fact181 Shared02.fact497 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic49 _ _ _ fact109 Shared03.fact180 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact184 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic49 _ _ _ fact112 Shared03.fact244 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition185 : Nonempty (sp5) := by
  have h453 : Nonempty (Circle × Circle) := condition45
  let : Nonempty (Circle × Circle) := h453
  have h452 : Nonempty (sp5) := inferInstance
  exact h452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition186 : Nonempty Bool := by
  have h456 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h456
  have h455 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h456
    exact (inferInstance))
  exact h455
private theorem fact187 : ¬(PreconnectedSpace (sp3)) :=
  have _h454 : Nonempty (sp5) := condition185
  have _h457 : Nonempty Bool := condition186
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h460 : Nonempty (sp5) := condition185
  have _h461 : Nonempty Bool := condition186
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact189 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic53 _ _ _ fact141 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact191 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic53 _ _ _ fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact193 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic53 _ _ _ fact146 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact194 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic53 _ _ _ fact147 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact195 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic53 _ _ _ fact149 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (Bool)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic53 _ _ _ fact151 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic53 _ _ _ fact152 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (Bool)))
private theorem fact198 : ¬(DiscreteTopology (sp3)) :=
  propLogic53 _ _ _ fact153 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic53 _ _ _ fact155 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (Bool)))
private theorem fact200 : ¬(ContractibleSpace (sp3)) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact201 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic3 _ _ fact187 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact202 : CompactSpace (sp3) :=
  propLogic49 _ _ _ fact158 Shared03.fact201 («conditional_rule.sum-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact203 : LocallyCompactSpace (sp3) :=
  propLogic49 _ _ _ fact159 Shared03.fact228 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact204 : SigmaCompactSpace (sp3) :=
  propLogic49 _ _ _ fact160 Shared03.fact513 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic44 _ _ _ Shared02.fact116 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact206 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic55 _ _ _ Shared03.fact495 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h500 : Nonempty (sp5) := condition185
  have _h501 : Nonempty Bool := condition186
  propLogic152 _ _ _ fact141 Shared03.fact500 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp5)) (Y := (Bool)))
private theorem fact208 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact209 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic12 _ _ _ fact167 Shared03.fact295 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp5)) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact211 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic101 _ _ _ Shared02.fact120 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact212 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic95 _ _ _ _ _ fact158 Shared03.fact201 fact170 («conditional_rule.sum-linearly-orderable-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact213 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic53 _ _ _ fact172 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (Bool)))
private theorem fact214 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic53 _ _ _ fact174 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (Bool)))
private theorem fact215 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic49 _ _ _ fact176 Shared03.fact522 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact216 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic49 _ _ _ fact178 Shared03.fact488 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact217 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic49 _ _ _ fact182 Shared03.fact523 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact218 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic49 _ _ _ fact183 Shared03.fact179 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (Bool)))
private theorem fact219 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic49 _ _ _ fact184 Shared03.fact243 («conditional_rule.sum-separable» (X := (sp5)) (Y := (Bool)))
private theorem fact220 : ¬(PreconnectedSpace (sp8)) :=
  have _h528 : Nonempty (Circle × Circle) := condition45
  have _h529 : Nonempty Bool := condition186
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact221 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h532 : Nonempty (Circle × Circle) := condition45
  have _h533 : Nonempty Bool := condition186
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact222 : LocallyConnectedSpace (sp8) :=
  propLogic35 _ _ _ fact115 Shared03.fact500 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact223 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact224 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic41 _ _ _ fact143 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact225 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact226 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic41 _ _ _ fact136 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact227 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic41 _ _ _ fact125 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact228 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic41 _ _ _ fact148 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic41 _ _ _ fact150 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact230 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h553 : Nonempty Circle := condition44
  have _h554 : Nonempty Circle := condition44
  propLogic62 _ _ Shared01.fact111 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact231 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic41 _ _ _ fact230 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact232 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h559 : Nonempty Circle := condition44
  propLogic52 _ _ Shared01.fact91 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact233 : ¬(DiscreteTopology (sp8)) :=
  propLogic41 _ _ _ fact232 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact234 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic41 _ _ _ fact154 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact235 : ¬(ContractibleSpace (sp8)) :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact236 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact237 : CompactSpace (sp8) :=
  propLogic35 _ _ _ fact132 Shared03.fact201 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact238 : LocallyCompactSpace (sp8) :=
  propLogic35 _ _ _ fact60 Shared03.fact228 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact239 : SigmaCompactSpace (sp8) :=
  propLogic35 _ _ _ fact78 Shared03.fact513 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact240 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic42 _ _ _ Shared02.fact116 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact241 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic103 _ _ _ Shared03.fact495 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact242 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h579 : Nonempty (Circle × Circle) := condition45
  have _h580 : Nonempty Bool := condition186
  propLogic173 _ _ _ _ _ fact125 Shared03.fact296 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact243 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact244 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic19 _ _ _ fact166 Shared03.fact295 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact245 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact246 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic117 _ _ _ Shared02.fact120 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact247 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic147 _ _ _ _ _ fact132 Shared03.fact201 fact134 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact248 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic41 _ _ _ fact171 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact249 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic41 _ _ _ fact173 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact250 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic35 _ _ _ fact175 Shared03.fact522 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact251 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic35 _ _ _ fact177 Shared03.fact488 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact252 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic35 _ _ _ fact181 Shared03.fact523 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact253 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic35 _ _ _ fact109 Shared03.fact179 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact254 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic35 _ _ _ fact112 Shared03.fact243 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact255 : ¬(PreconnectedSpace (sp7)) :=
  have _h607 : Nonempty Bool := condition186
  have _h608 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared03.fact276 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact256 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h611 : Nonempty Bool := condition186
  have _h612 : Nonempty (Circle × Circle) := condition45
  propLogic53 _ _ _ Shared02.fact95 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact257 : LocallyConnectedSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact500 fact115 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic122 _ _ _ Shared03.fact215 fact117 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact259 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic3 _ _ fact258 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact260 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h621 : Nonempty Bool := condition186
  have _h622 : Nonempty (Circle × Circle) := condition45
  propLogic44 _ _ _ fact136 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h625 : Nonempty Bool := condition186
  have _h626 : Nonempty (Circle × Circle) := condition45
  propLogic44 _ _ _ fact125 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h629 : Nonempty Bool := condition186
  have _h630 : Nonempty (Circle × Circle) := condition45
  propLogic44 _ _ _ fact148 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h633 : Nonempty Bool := condition186
  have _h634 : Nonempty (Circle × Circle) := condition45
  propLogic44 _ _ _ fact150 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact264 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h637 : Nonempty Bool := condition186
  have _h638 : Nonempty (Circle × Circle) := condition45
  propLogic44 _ _ _ fact230 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact265 : ¬(DiscreteTopology (sp7)) :=
  have _h641 : Nonempty Bool := condition186
  propLogic114 _ _ fact232 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact266 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h644 : Nonempty Bool := condition186
  have _h645 : Nonempty (Circle × Circle) := condition45
  propLogic101 _ _ _ fact154 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact267 : SigmaCompactSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact513 fact78 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact268 : RegularSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact75 Shared01.fact75 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact269 : RegularSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact233 fact268 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact270 : T1Space (sp7) :=
  propLogic12 _ _ _ Shared03.fact209 fact65 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact271 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have _h657 : Nonempty Bool := condition186
  have _h658 : Nonempty (Circle × Circle) := condition45
  propLogic101 _ _ _ fact173 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact272 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic98 _ _ _ _ _ fact267 fact269 fact270 fact271 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact273 : ¬(ContractibleSpace (sp7)) :=
  propLogic53 _ _ _ Shared02.fact96 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact274 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic123 _ _ _ Shared02.fact103 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact275 : CompactSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact201 fact132 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact276 : LocallyCompactSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact228 fact60 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact277 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic94 _ _ _ Shared02.fact116 fact81 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact278 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic44 _ _ _ fact162 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact279 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic63 _ _ Shared01.fact100 Shared01.fact100 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact280 : TopologyByExample.HomogeneousSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact213 fact279 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact281 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact282 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact283 : TopologyByExample.BihomogeneousSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact212 fact282 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact284 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic253 _ _ _ _ _ Shared03.fact178 fact166 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact285 : TopologyByExample.AdmitsTopologicalGroupStructure (sp7) :=
  propLogic12 _ _ _ Shared03.fact211 fact281 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact286 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h686 : Nonempty Bool := condition186
  have _h687 : Nonempty (Circle × Circle) := condition45
  propLogic123 _ _ _ Shared02.fact120 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact287 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h690 : Nonempty Bool := condition186
  have _h691 : Nonempty (Circle × Circle) := condition45
  propLogic241 _ _ _ _ _ fact132 fact134 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact288 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h694 : Nonempty Bool := condition186
  have _h695 : Nonempty (Circle × Circle) := condition45
  propLogic101 _ _ _ fact171 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact289 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic254 _ _ _ _ _ _ _ _ Shared03.fact178 fact175 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact290 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact488 fact177 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact291 : NormalSpace (sp7) :=
  have _h703 : Nonempty Bool := condition186
  propLogic215 _ _ _ Shared03.fact178 fact180 («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact292 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic11 _ _ _ fact291 fact289 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact293 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact179 fact109 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact294 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic12 _ _ _ Shared03.fact243 fact112 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact295 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic185 _ _ Shared01.fact97 Shared01.fact97 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact296 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact297 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic66 _ _ Shared01.fact98 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact298 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h717 : Nonempty Circle := condition44
  have _h718 : Nonempty Circle := condition44
  propLogic66 _ _ Shared01.fact110 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition299 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h721 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h721
private theorem fact300 : ¬(PreconnectedSpace (sp2)) :=
  have _h722 : Nonempty TopologyByExample.OpenRigidDendrite := condition299
  have _h723 : Nonempty TopologyByExample.OpenRigidDendrite := condition299
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact301 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h726 : Nonempty TopologyByExample.OpenRigidDendrite := condition299
  have _h727 : Nonempty TopologyByExample.OpenRigidDendrite := condition299
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact302 : LocallyConnectedSpace (sp2) :=
  propLogic67 _ _ Shared00.fact166 Shared00.fact166 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact303 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact304 : T1Space (sp2) :=
  propLogic67 _ _ Shared00.fact154 Shared00.fact154 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact305 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic62 _ _ Shared00.fact170 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact306 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic0 _ _ _ fact304 fact305 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact307 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic62 _ _ Shared00.fact175 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact308 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic62 _ _ Shared00.fact176 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact309 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic62 _ _ Shared00.fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact310 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic62 _ _ Shared00.fact173 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact311 : ¬(DiscreteTopology (sp2)) :=
  propLogic62 _ _ Shared00.fact161 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact312 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic62 _ _ Shared00.fact171 («conditional_rule.sum-punctiform» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact313 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic67 _ _ Shared00.fact155 Shared00.fact155 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact314 : ¬(ContractibleSpace (sp2)) :=
  propLogic4 _ _ fact301 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact315 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact316 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (sp2)))
private theorem fact317 : ¬(CompactSpace (sp2)) :=
  propLogic62 _ _ Shared00.fact142 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact318 : LocallyCompactSpace (sp2) :=
  propLogic67 _ _ Shared00.fact148 Shared00.fact148 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact319 : SigmaCompactSpace (sp2) :=
  propLogic67 _ _ Shared00.fact150 Shared00.fact150 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact320 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic62 _ _ Shared00.fact169 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact321 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic68 _ _ Shared00.fact165 Shared00.fact165 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact322 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic16 _ _ _ Shared00.fact172 Shared00.fact164 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact323 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic62 _ _ fact322 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact324 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact325 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact326 : SecondCountableTopology (sp2) :=
  propLogic67 _ _ Shared00.fact146 Shared00.fact146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact327 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic86 _ _ _ fact326 fact323 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact328 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact325 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact329 : ¬(TopologyByExample.RigidSpace (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact330 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic62 _ _ Shared00.fact159 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h784 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h781 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic23 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact326 fact330 h784
  exact h781
private theorem fact332 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic67 _ _ Shared00.fact156 Shared00.fact156 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact333 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic67 _ _ Shared00.fact157 Shared00.fact157 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact334 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic67 _ _ Shared00.fact158 Shared00.fact158 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact335 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic67 _ _ Shared00.fact177 Shared00.fact177 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact336 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic67 _ _ Shared00.fact140 Shared00.fact140 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact337 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic67 _ _ Shared00.fact174 Shared00.fact174 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact338 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact339 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact340 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact341 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact342 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact343 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition344 : Nonempty TopologyByExample.WarsawCircle := by
  have h803 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h803
private theorem fact345 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h804 : Nonempty TopologyByExample.WarsawCircle := condition344
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact346 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic83 _ _ _ fact340 fact345 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact347 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact342 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact348 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact349 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h811 : Nonempty TopologyByExample.WarsawCircle := condition344
  propLogic33 _ _ _ fact348 fact343 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact350 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic229 _ _ _ _ fact341 fact347 fact349 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
private theorem fact351 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic26 _ _ _ fact341 fact345 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact352 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact342 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact353 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic33 _ _ _ fact339 fact352 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact354 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact355 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact356 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic33 _ _ _ fact339 fact355 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact357 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ _ fact340 fact345 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact358 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact359 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact360 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact361 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact360 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact362 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact363 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact364 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic12 _ _ _ fact362 fact363 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact365 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact366 : T2Space TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact367 : BaireSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact360 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.WarsawCircle)))
private theorem fact368 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  propLogic25 _ _ _ _ _ fact366 fact367 fact365 fact338 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.WarsawCircle)))
private theorem fact369 : T1Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact370 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic24 _ _ _ _ fact339 fact369 fact345 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact371 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact372 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact371 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact373 : TopologyByExample.EuclideanEmbeddable TopologyByExample.WarsawCircle := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact374 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact373 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact375 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic126 _ _ _ _ _ fact339 fact374 fact367 fact371 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact376 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic4 _ _ fact372 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact377 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h859 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * -
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h858 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic83 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact339 fact342 h859
  exact h858
private theorem fact379 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact380 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic21 _ _ _ _ _ fact365 fact362 fact369 fact359 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact381 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact382 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic22 _ _ _ _ fact381 fact374 fact362 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact383 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic14 _ _ _ fact348 fact366 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact384 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic11 _ _ _ fact383 fact381 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact385 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ fact374 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact386 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact387 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact388 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact389 : LocallyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact390 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact391 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact392 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact391 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact393 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact394 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact393 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact395 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact394 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact396 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact397 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact396 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact398 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact399 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact398 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact400 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic12 _ _ _ fact397 fact399 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact401 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact402 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact403 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact404 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact396 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact405 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact404 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact406 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact407 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact408 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic283 _ _ _ _ _ _ _ fact400 fact401 fact403 fact405 fact406 fact407 (fun _ h2 _ _ _ h6 ↦ «conditional_rule.lc-noncompact-zero-dim-2nd-t1-no-iso-implies-cdh» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h2 := h2) (h6 := h6))
private theorem fact409 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact407 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact410 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic18 _ _ _ fact388 fact409 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact411 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact393 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact412 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact413 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact387 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact414 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact415 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact398 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact416 : BaireSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic12 _ _ _ fact397 fact399 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition417 : Nonempty TopologyByExample.ClosedRealRaySums.Space := by
  have h918 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  exact h918
private theorem fact418 : ¬(Subsingleton TopologyByExample.ClosedRealRaySums.Space) :=
  have _h919 : Nonempty TopologyByExample.ClosedRealRaySums.Space := condition417
  propLogic3 _ _ fact406 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact419 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic15 _ _ _ _ _ fact404 fact416 fact415 fact418 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact420 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact421 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact420 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact422 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic4 _ _ fact421 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact423 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact424 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact425 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact402 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact426 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact427 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact402 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h934 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h933 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic2 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact424 h934
    exact h933
private theorem fact429 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic17 _ _ _ _ fact403 fact428 fact427 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact430 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic12 _ _ _ fact396 fact399 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact431 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic29 _ _ fact407 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact432 : ¬(PreconnectedSpace (sp6)) :=
  have _h941 : Nonempty unitInterval := condition1
  have _h942 : Nonempty unitInterval := condition1
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact433 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h945 : Nonempty unitInterval := condition1
  have _h946 : Nonempty unitInterval := condition1
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact434 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic4 _ _ fact432 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact435 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic0 _ _ _ Shared00.fact492 Shared00.fact499 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact436 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic62 _ _ Shared03.fact542 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact437 : ¬(DiscreteTopology (sp6)) :=
  propLogic62 _ _ Shared03.fact350 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact438 : ¬(ContractibleSpace (sp6)) :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact439 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic3 _ _ fact432 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact440 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic62 _ _ Shared03.fact539 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact441 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic4 _ _ Shared00.fact484 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp6)))
private theorem fact442 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact441 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact443 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := TopologyByExample.PolishSpaces.twoClosedIntervals_not_cdh
private theorem fact444 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact445 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic66 _ _ Shared03.fact541 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact446 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic106 _ _ _ Shared03.fact347 Shared03.fact350 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact447 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic3 _ _ fact446 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact448 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic4 _ _ Shared03.fact536 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact449 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition450 : Nonempty ℝ := by
  have h979 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h979
private theorem fact451 : ¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h980 : Nonempty ℝ := condition450
  have _h981 : Nonempty unitInterval := condition1
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact452 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h984 : Nonempty ℝ := condition450
  have _h985 : Nonempty unitInterval := condition1
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact453 : LocallyConnectedSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact272 Shared03.fact377 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact454 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact451 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact455 : T1Space ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact283 Shared03.fact412 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact456 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared02.fact287 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact457 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogic0 _ _ _ fact455 fact456 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact458 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared02.fact285 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact459 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared02.fact289 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact460 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared02.fact295 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact461 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared01.fact252 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact462 : ¬(DiscreteTopology ((ℝ) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared02.fact266 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact463 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared02.fact276 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact464 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact256 Shared03.fact534 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact465 : ¬(ContractibleSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact466 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval))) :=
  propLogic3 _ _ fact451 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact467 : ¬(CompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared02.fact243 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact468 : LocallyCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared01.fact233 Shared03.fact537 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact469 : SigmaCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared01.fact258 Shared03.fact538 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact470 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared02.fact274 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact471 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogic37 _ _ _ Shared02.fact267 Shared03.fact535 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact472 : ¬(TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic42 _ _ _ Shared03.fact540 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact473 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact472 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact474 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact473 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact475 : SecondCountableTopology ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact278 Shared03.fact399 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact476 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic86 _ _ _ fact475 fact472 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact477 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact474 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact478 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic116 _ _ _ Shared01.fact249 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact479 : ¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder) :=
  have _h1040 : Nonempty unitInterval := condition1
  propLogic169 _ _ _ _ _ Shared02.fact262 Shared02.fact260 Shared03.fact328 Shared02.fact243 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact480 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact248 Shared03.fact398 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact481 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact251 Shared03.fact532 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact482 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact254 Shared03.fact533 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact483 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact249 Shared03.fact531 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact484 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact292 Shared03.fact543 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact485 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact245 Shared03.fact330 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact486 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact279 Shared03.fact404 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition487 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := by
  have h1059 : Nonempty (ℕ → Bool) := condition138
  let : Nonempty (ℕ → Bool) := h1059
  have h1058 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := inferInstance
  exact h1058
private theorem fact488 : ¬(PreconnectedSpace (sp4)) :=
  have _h1057 : Nonempty ℝ := condition450
  have _h1060 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition487
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact489 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h1063 : Nonempty ℝ := condition450
  have _h1064 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition487
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact490 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic41 _ _ _ Shared03.fact277 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact491 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic156 _ _ _ fact490 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact492 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic4 _ _ fact488 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact493 : T1Space ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact210 Shared03.fact412 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact494 : T1Space (sp4) :=
  propLogic155 _ _ _ Shared02.fact283 fact493 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact495 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic154 _ _ _ Shared02.fact287 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact496 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact494 fact495 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact497 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic154 _ _ _ Shared02.fact285 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact498 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic154 _ _ _ Shared02.fact289 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact499 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic154 _ _ _ Shared02.fact295 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact500 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic154 _ _ _ Shared01.fact252 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact501 : ¬(DiscreteTopology (sp4)) :=
  propLogic154 _ _ _ Shared02.fact266 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact502 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic154 _ _ _ Shared02.fact276 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact503 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact269 Shared03.fact534 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact504 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic155 _ _ _ Shared02.fact256 fact503 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact505 : ¬(ContractibleSpace (sp4)) :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact506 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact507 : ¬(CompactSpace (sp4)) :=
  propLogic154 _ _ _ Shared02.fact243 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact508 : LocallyCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact229 Shared03.fact537 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact509 : LocallyCompactSpace (sp4) :=
  propLogic155 _ _ _ Shared01.fact233 fact508 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact510 : SigmaCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact247 Shared03.fact538 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact511 : SigmaCompactSpace (sp4) :=
  propLogic155 _ _ _ Shared01.fact258 fact510 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact512 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic154 _ _ _ Shared02.fact274 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact513 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic37 _ _ _ Shared03.fact217 Shared03.fact535 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact514 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic206 _ _ _ Shared02.fact267 fact513 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact515 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h1117 : Nonempty ℝ := condition450
  have _h1118 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition487
  propLogic237 _ _ _ Shared02.fact272 fact490 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact516 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact515 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact517 : SecondCountableTopology ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact237 Shared03.fact399 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact518 : SecondCountableTopology (sp4) :=
  propLogic155 _ _ _ Shared02.fact278 fact517 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact519 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic42 _ _ _ Shared03.fact540 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact520 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic156 _ _ _ fact519 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact521 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic86 _ _ _ fact518 fact520 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp4)))
private theorem fact522 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact516 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact523 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic159 _ _ _ Shared01.fact249 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact524 : CompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact202 Shared03.fact328 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact525 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h1139 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition487
  propLogic169 _ _ _ _ _ Shared02.fact262 Shared02.fact260 fact524 Shared02.fact243 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact526 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact186 Shared03.fact398 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact527 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic155 _ _ _ Shared02.fact248 fact526 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact528 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact447 Shared03.fact532 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact529 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic155 _ _ _ Shared02.fact251 fact528 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact530 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact453 Shared03.fact533 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact531 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic155 _ _ _ Shared02.fact254 fact530 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact532 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact187 Shared03.fact531 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact533 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic155 _ _ _ Shared02.fact249 fact532 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact534 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared02.fact497 Shared03.fact543 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact535 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic155 _ _ _ Shared02.fact292 fact534 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact536 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact180 Shared03.fact330 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact537 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic155 _ _ _ Shared02.fact245 fact536 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact538 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact244 Shared03.fact404 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact539 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic155 _ _ _ Shared02.fact279 fact538 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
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
theorem witness11 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact37, fact40, fact48, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact68, fact71, fact73, fact75, fact77, fact80, fact83, fact84, fact87, fact88, fact95, fact96, fact97, fact98, fact100, fact102, fact104, fact106, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact37) (dec_true fact40) (dec_false fact48) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact68) (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_true fact80) (dec_false fact83) (dec_false fact84) (dec_false fact87) (dec_false fact88) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact111, fact114⟩, realises11⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact36, fact39, fact116, fact118, fact119, fact99, fact120, fact121, fact122, fact123, fact49, fact124, fact126, fact70, fact72, fact74, fact76, fact79, fact82, fact67, fact127, fact128, fact129, fact130, fact131, fact135, fact137, fact101, fact103, fact105, fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact36) (dec_true fact39) (dec_true fact116) (dec_false fact118) (dec_false fact119) (dec_false fact99) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact49) (dec_false fact124) (dec_false fact126) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_true fact79) (dec_false fact82) (dec_false fact67) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact135) (dec_false fact137) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact110, fact113⟩, realises13⟩
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨fact139, fact140, fact141, fact142, fact145, fact146, fact147, fact149, fact151, fact152, fact153, fact155, fact144, fact156, fact157, fact158, fact159, fact160, fact161, fact163, fact164, fact165, fact167, fact168, fact169, fact170, fact172, fact174, fact176, fact178, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_false fact144) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_true fact176) (dec_true fact178) (dec_true fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨fact183, fact184⟩, realises88⟩
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact187, fact188, fact189, fact190, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact191, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact191) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203) (dec_true fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_true fact216) (dec_true fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact218, fact219⟩, realises92⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact220, fact221, fact222, fact223, fact225, fact226, fact227, fact228, fact229, fact231, fact233, fact234, fact224, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_false fact234) (dec_false fact224) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_true fact251) (dec_true fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨fact253, fact254⟩, realises93⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact272, fact273, fact274, fact275, fact276, fact267, fact277, fact278, fact280, fact283, fact284, fact285, fact286, fact287, fact288, fact271, fact289, fact290, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_true fact276) (dec_true fact267) (dec_false fact277) (dec_false fact278) (dec_true fact280) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact271) (dec_true fact289) (dec_true fact290) (dec_true fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact293, fact294⟩, realises98⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact35, fact38, fact115, fact295, fact296, fact136, fact125, fact148, fact150, fact230, fact232, fact154, fact143, fact69, fact297, fact132, fact60, fact78, fact81, fact162, fact279, fact282, fact166, fact281, fact298, fact134, fact171, fact173, fact175, fact177, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact35) (dec_true fact38) (dec_true fact115) (dec_false fact295) (dec_false fact296) (dec_false fact136) (dec_false fact125) (dec_false fact148) (dec_false fact150) (dec_false fact230) (dec_false fact232) (dec_false fact154) (dec_false fact143) (dec_false fact69) (dec_false fact297) (dec_true fact132) (dec_true fact60) (dec_true fact78) (dec_false fact81) (dec_false fact162) (dec_true fact279) (dec_true fact282) (dec_true fact166) (dec_true fact281) (dec_false fact298) (dec_false fact134) (dec_false fact171) (dec_false fact173) (dec_true fact175) (dec_true fact177) (dec_true fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact109, fact112⟩, realises99⟩
-- 0010000000001000110000000001111: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyConnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(ContractibleSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (SigmaCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), @OrderTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := ⟨fact300, fact301, fact302, fact303, fact306, fact305, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact316, fact317, fact318, fact319, fact320, fact321, fact324, fact325, fact327, fact328, fact329, fact331, fact330, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact306) (dec_false fact305) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact324) (dec_false fact325) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact331) (dec_false fact330) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_true fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, ⟨fact336, fact337⟩, realises114⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact339, fact341, fact342, fact346, fact350, fact351, fact353, fact354, fact356, fact357, fact352, fact358, fact359, fact343, fact338, fact348, fact364, fact365, fact368, fact370, fact371, fact372, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact339) (dec_true fact341) (dec_false fact342) (dec_false fact346) (dec_false fact350) (dec_false fact351) (dec_false fact353) (dec_false fact354) (dec_false fact356) (dec_false fact357) (dec_false fact352) (dec_false fact358) (dec_true fact359) (dec_false fact343) (dec_true fact338) (dec_true fact348) (dec_true fact364) (dec_true fact365) (dec_false fact368) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_true fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact360, fact385⟩, realises123⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact386, fact387, fact390, fact391, fact392, fact393, fact394, fact395, fact408, fact410, fact409, fact411, fact412, fact413, fact414, fact401, fact400, fact415, fact419, fact406, fact420, fact421, fact407, fact422, fact423, fact424, fact402, fact425, fact426, fact427, fact429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact386) (dec_false fact387) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact408) (dec_false fact410) (dec_false fact409) (dec_false fact411) (dec_true fact412) (dec_false fact413) (dec_false fact414) (dec_false fact401) (dec_true fact400) (dec_true fact415) (dec_false fact419) (dec_false fact406) (dec_false fact420) (dec_false fact421) (dec_false fact407) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_true fact402) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_true fact429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact430, fact431⟩, realises161⟩
-- 0010000000001001110000000111111: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (LocallyConnectedSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(DiscreteTopology (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval)) ∧ (¬(ContractibleSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (unitInterval ⊕ unitInterval))) ∧ (CompactSpace (unitInterval ⊕ unitInterval)) ∧ (LocallyCompactSpace (unitInterval ⊕ unitInterval)) ∧ (SigmaCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval)) := ⟨fact432, fact433, Shared00.fact481, fact434, fact435, Shared00.fact499, Shared00.fact494, Shared00.fact501, Shared00.fact508, fact436, fact437, Shared00.fact486, Shared00.fact466, fact438, fact439, Shared00.fact452, Shared00.fact479, Shared00.fact491, fact440, Shared00.fact474, fact441, fact442, fact443, fact444, fact445, Shared00.fact476, Shared00.fact462, Shared00.fact461, Shared00.fact464, Shared00.fact459, Shared00.fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false fact432) (dec_false fact433) (dec_true Shared00.fact481) (dec_false fact434) (dec_false fact435) (dec_false Shared00.fact499) (dec_false Shared00.fact494) (dec_false Shared00.fact501) (dec_false Shared00.fact508) (dec_false fact436) (dec_false fact437) (dec_false Shared00.fact486) (dec_true Shared00.fact466) (dec_false fact438) (dec_false fact439) (dec_true Shared00.fact452) (dec_true Shared00.fact479) (dec_true Shared00.fact491) (dec_false fact440) (dec_false Shared00.fact474) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true Shared00.fact476) (dec_true Shared00.fact462) (dec_true Shared00.fact461) (dec_true Shared00.fact464) (dec_true Shared00.fact459) (dec_true Shared00.fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨Shared00.fact456, Shared00.fact489⟩, realises164⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared03.fact341, Shared03.fact389, Shared03.fact377, fact446, fact447, Shared03.fact351, Shared03.fact420, Shared03.fact424, Shared03.fact431, Shared03.fact542, Shared03.fact350, Shared03.fact419, Shared03.fact534, Shared03.fact530, Shared03.fact340, Shared03.fact328, Shared03.fact537, Shared03.fact538, Shared03.fact539, Shared03.fact535, Shared03.fact536, fact448, Shared03.fact349, fact449, Shared03.fact541, Shared03.fact528, Shared03.fact398, Shared03.fact532, Shared03.fact533, Shared03.fact531, Shared03.fact543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared03.fact341) (dec_true Shared03.fact389) (dec_true Shared03.fact377) (dec_false fact446) (dec_false fact447) (dec_false Shared03.fact351) (dec_false Shared03.fact420) (dec_false Shared03.fact424) (dec_false Shared03.fact431) (dec_false Shared03.fact542) (dec_false Shared03.fact350) (dec_false Shared03.fact419) (dec_true Shared03.fact534) (dec_true Shared03.fact530) (dec_true Shared03.fact340) (dec_true Shared03.fact328) (dec_true Shared03.fact537) (dec_true Shared03.fact538) (dec_false Shared03.fact539) (dec_false Shared03.fact535) (dec_false Shared03.fact536) (dec_false fact448) (dec_false Shared03.fact349) (dec_false fact449) (dec_false Shared03.fact541) (dec_true Shared03.fact528) (dec_true Shared03.fact398) (dec_true Shared03.fact532) (dec_true Shared03.fact533) (dec_true Shared03.fact531) (dec_true Shared03.fact543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared03.fact330, Shared03.fact404⟩, realises165⟩
-- 0010000000001000110000000011111: sum(real-line, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) := ⟨fact451, fact452, fact453, fact454, fact457, fact456, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact473, fact474, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((ℝ) ⊕ (unitInterval)) = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  Core.mk_realises 2080575492 (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_false fact457) (dec_false fact456) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_true fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact473) (dec_false fact474) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_true fact481) (dec_true fact482) (dec_true fact483) (dec_true fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact485, fact486⟩, realises211⟩
-- 0000000000001000110000000011111: sum(real-line, sum(cantor-set, unit-interval))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) := ⟨fact488, fact489, fact491, fact492, fact496, fact495, fact497, fact498, fact499, fact500, fact501, fact502, fact504, fact505, fact506, fact507, fact509, fact511, fact512, fact514, fact515, fact516, fact521, fact522, fact523, fact525, fact527, fact529, fact531, fact533, fact535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  Core.mk_realises 2080575488 (dec_false fact488) (dec_false fact489) (dec_false fact491) (dec_false fact492) (dec_false fact496) (dec_false fact495) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_true fact509) (dec_true fact511) (dec_false fact512) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact525) (dec_true fact527) (dec_true fact529) (dec_true fact531) (dec_true fact533) (dec_true fact535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), inferInstance, ⟨fact537, fact539⟩, realises216⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
