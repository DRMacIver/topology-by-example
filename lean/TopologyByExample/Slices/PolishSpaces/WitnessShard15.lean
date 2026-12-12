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
import TopologyByExample.Theorems.CWOrderedRegions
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
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)
private noncomputable abbrev sp4 := ((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp5 := (ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))
private noncomputable abbrev sp6 := (Circle × Circle) ⊕ (ℕ → Bool)
private noncomputable abbrev sp7 := unitInterval ⊕ unitInterval
private noncomputable abbrev sp8 := (Bool) × (Circle × Circle)
private noncomputable abbrev sp9 := (Circle × Circle) ⊕ (Bool)
private noncomputable abbrev sp10 := (ℕ → ℝ) ⊕ (unitInterval)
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
private theorem fact2 : ¬(PreconnectedSpace (sp10)) :=
  have _h3 : Nonempty (ℕ → ℝ) := condition0
  have _h5 : Nonempty unitInterval := condition1
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h8 : Nonempty (ℕ → ℝ) := condition0
  have _h9 : Nonempty unitInterval := condition1
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact4 : LocallyConnectedSpace (sp10) :=
  propLogic103 _ _ _ Shared01.fact394 Shared03.fact464 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic59 _ _ _ Shared02.fact490 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact506 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact504 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact508 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact512 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact398 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact13 : ¬(DiscreteTopology (sp10)) :=
  propLogic59 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact495 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact15 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact17 : ¬(CompactSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact473 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact18 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact492 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact19 : ¬(SigmaCompactSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact502 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact468 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic72 _ _ _ Shared01.fact391 Shared03.fact460 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h48 : Nonempty (ℕ → ℝ) := condition0
  have _h49 : Nonempty unitInterval := condition1
  propLogic185 _ _ _ _ _ Shared02.fact492 Shared03.fact463 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic186 _ _ _ _ _ _ _ _ _ _ Shared02.fact500 Shared03.fact475 Shared01.fact390 Shared03.fact463 Shared03.fact447 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic64 _ _ _ Shared01.fact397 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact27 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) :=
  have _h60 : Nonempty unitInterval := condition1
  propLogic188 _ _ _ _ _ Shared01.fact379 Shared01.fact392 Shared03.fact438 Shared02.fact473 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic59 _ _ _ Shared02.fact487 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact29 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact484 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact30 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact483 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.CountableDimensionalSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact481 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact32 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10)) :=
  propLogic59 _ _ _ Shared02.fact510 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact33 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic103 _ _ _ Shared02.fact475 Shared03.fact441 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact34 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic103 _ _ _ Shared02.fact500 Shared03.fact475 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact35 : PreconnectedSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact8 Shared02.fact8 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact36 : PreconnectedSpace (sp1) :=
  propLogic9 _ _ _ Shared00.fact398 fact35 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact37 : PreconnectedSpace (sp0) :=
  propLogic9 _ _ _ fact36 Shared03.fact6 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact38 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact7 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic9 _ _ _ Shared00.fact439 fact38 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact40 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic9 _ _ _ fact39 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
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
  propLogic83 _ _ _ Shared03.fact24 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact49 : ¬(DiscreteTopology (sp1)) :=
  have _h108 : Nonempty (Circle × Circle) := condition45
  propLogic52 _ _ Shared00.fact413 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact50 : ¬(Subsingleton (sp1)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact51 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic134 _ _ _ fact50 Shared03.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact52 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact51 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact53 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h115 : Nonempty (sp1) := condition46
  have _h116 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic83 _ _ _ Shared03.fact42 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact54 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h119 : Nonempty (sp1) := condition46
  have _h120 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic83 _ _ _ Shared03.fact37 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact55 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h123 : Nonempty (sp1) := condition46
  have _h124 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic83 _ _ _ Shared03.fact43 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h127 : Nonempty (sp1) := condition46
  have _h128 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic83 _ _ _ Shared03.fact45 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact57 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h131 : Nonempty (sp1) := condition46
  have _h132 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic83 _ _ _ Shared03.fact40 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact58 : ¬(DiscreteTopology (sp0)) :=
  have _h135 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic52 _ _ fact49 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact59 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h138 : Nonempty (sp1) := condition46
  have _h139 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic132 _ _ _ Shared03.fact38 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact60 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h143 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h144 : Nonempty (Circle × Circle) := condition45
  propLogic135 _ _ _ Shared00.fact418 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact61 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h146 : Nonempty (sp1) := condition46
  have _h147 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic135 _ _ _ fact60 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact62 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact63 : ¬(ContractibleSpace (sp1)) :=
  propLogic83 _ _ _ fact62 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact64 : ¬(ContractibleSpace (sp0)) :=
  propLogic81 _ _ _ fact63 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact65 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic135 _ _ _ Shared00.fact416 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact66 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic135 _ _ _ fact65 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact67 : ¬(CompactSpace (sp1)) :=
  have _h159 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h160 : Nonempty (Circle × Circle) := condition45
  propLogic81 _ _ _ Shared00.fact385 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact68 : ¬(CompactSpace (sp0)) :=
  have _h162 : Nonempty (sp1) := condition46
  have _h163 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic81 _ _ _ fact67 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact69 : ¬(LocallyCompactSpace (sp1)) :=
  have _h167 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h168 : Nonempty (Circle × Circle) := condition45
  propLogic135 _ _ _ Shared00.fact424 («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact70 : ¬(LocallyCompactSpace (sp0)) :=
  have _h170 : Nonempty (sp1) := condition46
  have _h171 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic135 _ _ _ fact69 («conditional_rule.product-locally-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact71 : SigmaCompactSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact41 Shared02.fact41 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact72 : SigmaCompactSpace (sp1) :=
  propLogic9 _ _ _ Shared00.fact460 fact71 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact73 : SigmaCompactSpace (sp0) :=
  propLogic9 _ _ _ fact72 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic76 _ _ Shared02.fact37 Shared02.fact37 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact75 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic82 _ _ _ Shared00.fact435 fact74 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact76 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic82 _ _ _ fact75 Shared03.fact35 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic83 _ _ _ Shared03.fact28 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact78 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h190 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h191 : Nonempty (Circle × Circle) := condition45
  propLogic81 _ _ _ Shared00.fact476 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact79 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h193 : Nonempty (sp1) := condition46
  have _h194 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic81 _ _ _ fact78 («conditional_rule.product-weakly-locally-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact80 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic136 _ _ _ fact79 fact76 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact82 : SecondCountableTopology (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact15 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact83 : SecondCountableTopology (sp1) :=
  propLogic9 _ _ _ Shared00.fact452 fact82 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact84 : SecondCountableTopology (sp0) :=
  propLogic9 _ _ _ fact83 Shared03.fact10 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : T2Space (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact35 Shared02.fact35 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact86 : T2Space (sp1) :=
  propLogic9 _ _ _ Shared00.fact465 fact85 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact87 : T2Space (sp0) :=
  propLogic9 _ _ _ fact86 Shared03.fact16 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ _ _ fact73 fact84 fact87 fact70 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact89 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact90 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h216 : Nonempty (sp1) := condition46
  have _h217 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic132 _ _ _ Shared03.fact39 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h220 : Nonempty (sp1) := condition46
  have _h221 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic267 _ _ _ _ _ Shared03.fact1 Shared03.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h225 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h226 : Nonempty (Circle × Circle) := condition45
  propLogic81 _ _ _ Shared00.fact470 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact93 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h228 : Nonempty (sp1) := condition46
  have _h229 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic134 _ _ _ fact92 Shared03.fact42 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact94 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h233 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h234 : Nonempty (Circle × Circle) := condition45
  propLogic135 _ _ _ Shared00.fact409 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact95 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h236 : Nonempty (sp1) := condition46
  have _h237 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic135 _ _ _ fact94 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h241 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h242 : Nonempty (Circle × Circle) := condition45
  propLogic135 _ _ _ Shared00.fact414 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact97 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h244 : Nonempty (sp1) := condition46
  have _h245 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic135 _ _ _ fact96 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact98 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h249 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h250 : Nonempty (Circle × Circle) := condition45
  propLogic135 _ _ _ Shared00.fact406 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact99 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h252 : Nonempty (sp1) := condition46
  have _h253 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic135 _ _ _ fact98 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h257 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h258 : Nonempty (Circle × Circle) := condition45
  propLogic135 _ _ _ Shared00.fact475 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact101 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h260 : Nonempty (sp1) := condition46
  have _h261 : Nonempty TopologyByExample.CombSpace := condition47
  propLogic135 _ _ _ fact100 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact102 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact6 Shared02.fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic9 _ _ _ Shared00.fact392 fact102 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic9 _ _ _ fact103 Shared03.fact4 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact14 Shared02.fact14 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact106 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic9 _ _ _ Shared00.fact457 fact105 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact107 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic9 _ _ _ fact106 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact34 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact109 : LocallyConnectedSpace (sp1) :=
  propLogic9 _ _ _ Shared00.fact431 fact108 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact110 : ¬(Subsingleton (Circle × Circle)) :=
  have _h281 : Nonempty (Circle × Circle) := condition45
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact111 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic134 _ _ _ Shared00.fact461 fact110 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact112 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact113 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h287 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h288 : Nonempty (Circle × Circle) := condition45
  propLogic81 _ _ _ Shared00.fact468 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact114 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h291 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h292 : Nonempty (Circle × Circle) := condition45
  propLogic81 _ _ _ Shared00.fact473 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact115 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h295 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h296 : Nonempty (Circle × Circle) := condition45
  propLogic81 _ _ _ Shared00.fact481 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact116 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h299 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h300 : Nonempty (Circle × Circle) := condition45
  propLogic81 _ _ _ Shared00.fact446 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact117 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h303 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h304 : Nonempty (Circle × Circle) := condition45
  propLogic135 _ _ _ Shared00.fact442 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact118 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic81 _ _ _ Shared00.fact422 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact119 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic136 _ _ _ fact78 fact75 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact120 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact121 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact72 fact83 fact86 fact69 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact122 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact123 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h317 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h318 : Nonempty (Circle × Circle) := condition45
  propLogic135 _ _ _ Shared00.fact444 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact124 : CompactSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact3 Shared02.fact3 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact125 : ¬(TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := TopologyByExample.LocalOrder.torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := by
  have h324 : (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := by
    clear * -
    let X : Type _ := Circle × Circle
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
  have h323 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := propLogic6 (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) fact125 h324
  exact h323
private theorem fact127 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h325 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h326 : Nonempty (Circle × Circle) := condition45
  propLogic267 _ _ _ _ _ fact124 fact126 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact128 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h330 : Nonempty Circle := condition44
  have _h331 : Nonempty Circle := condition44
  propLogic74 _ _ Shared02.fact44 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact129 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h333 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition43
  have _h334 : Nonempty (Circle × Circle) := condition45
  propLogic134 _ _ _ Shared00.fact470 fact128 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty (ℕ → Bool) := by
  have h338 : Nonempty (ℕ → Bool) := inferInstance
  exact h338
private theorem fact131 : ¬(PreconnectedSpace (sp6)) :=
  have _h337 : Nonempty (Circle × Circle) := condition45
  have _h339 : Nonempty (ℕ → Bool) := condition130
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact132 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h342 : Nonempty (Circle × Circle) := condition45
  have _h343 : Nonempty (ℕ → Bool) := condition130
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact133 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact134 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact135 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact136 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic81 _ _ _ fact135 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact137 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic81 _ _ _ fact128 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact139 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h357 : Nonempty Circle := condition44
  have _h358 : Nonempty Circle := condition44
  propLogic74 _ _ Shared02.fact43 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact140 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic81 _ _ _ fact139 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact141 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h363 : Nonempty Circle := condition44
  have _h364 : Nonempty Circle := condition44
  propLogic74 _ _ Shared02.fact45 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact142 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic81 _ _ _ fact141 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact143 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h369 : Nonempty Circle := condition44
  have _h370 : Nonempty Circle := condition44
  propLogic74 _ _ Shared02.fact47 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact144 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic81 _ _ _ fact143 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact145 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact146 : ¬(DiscreteTopology (sp6)) :=
  propLogic83 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact147 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h379 : Nonempty Circle := condition44
  have _h380 : Nonempty Circle := condition44
  propLogic197 _ _ Shared02.fact38 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact148 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic81 _ _ _ fact147 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact149 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact150 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact131 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact151 : CompactSpace (sp6) :=
  propLogic79 _ _ _ fact124 Shared03.fact241 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact152 : LocallyCompactSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact33 Shared02.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact153 : LocallyCompactSpace (sp6) :=
  propLogic79 _ _ _ fact152 Shared03.fact281 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact154 : SigmaCompactSpace (sp6) :=
  propLogic79 _ _ _ fact71 Shared03.fact296 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact155 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact156 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic74 _ _ Shared02.fact31 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact157 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic82 _ _ _ fact156 Shared03.fact275 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact158 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h402 : Nonempty (Circle × Circle) := condition45
  have _h403 : Nonempty (ℕ → Bool) := condition130
  propLogic220 _ _ _ fact108 Shared03.fact284 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact159 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact160 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact161 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic9 _ _ _ fact160 Shared03.fact368 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact162 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact159 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact163 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic132 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact164 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic154 _ _ _ _ _ fact124 Shared03.fact241 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact165 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact166 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic81 _ _ _ fact165 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact167 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact168 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic81 _ _ _ fact167 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact169 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact170 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic79 _ _ _ fact169 Shared03.fact380 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact171 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact17 Shared02.fact17 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact172 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic79 _ _ _ fact171 Shared03.fact257 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact173 : NormalSpace (Circle × Circle) :=
  propLogic200 _ _ _ _ _ _ Shared02.fact3 Shared02.fact16 Shared02.fact15 Shared02.fact36 Shared02.fact19 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact174 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic31 _ _ _ fact173 fact169 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact175 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic79 _ _ _ fact174 Shared03.fact417 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact176 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic79 _ _ _ fact102 Shared03.fact245 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact177 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic79 _ _ _ fact105 Shared03.fact253 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty (sp6) := by
  have h437 : Nonempty (Circle × Circle) := condition45
  let : Nonempty (Circle × Circle) := h437
  have h436 : Nonempty (sp6) := inferInstance
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty Bool := by
  have h440 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h440
  have h439 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h440
    exact (inferInstance))
  exact h439
private theorem fact180 : ¬(PreconnectedSpace (sp4)) :=
  have _h438 : Nonempty (sp6) := condition178
  have _h441 : Nonempty Bool := condition179
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h444 : Nonempty (sp6) := condition178
  have _h445 : Nonempty Bool := condition179
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (sp6)) (Y := (Bool)))
private theorem fact182 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic81 _ _ _ fact133 («conditional_rule.sum-locally-connected» (X := (sp6)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact184 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic81 _ _ _ fact136 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp6)) (Y := (Bool)))
private theorem fact185 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact184 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic81 _ _ _ fact138 («conditional_rule.sum-totally-path-disconnected» (X := (sp6)) (Y := (Bool)))
private theorem fact187 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic81 _ _ _ fact140 («conditional_rule.sum-totally-disconnected» (X := (sp6)) (Y := (Bool)))
private theorem fact188 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic81 _ _ _ fact142 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (Bool)))
private theorem fact189 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic81 _ _ _ fact144 («conditional_rule.sum-zero-dimensional» (X := (sp6)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic81 _ _ _ fact145 («conditional_rule.sum-scattered» (X := (sp6)) (Y := (Bool)))
private theorem fact191 : ¬(DiscreteTopology (sp4)) :=
  propLogic81 _ _ _ fact146 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic81 _ _ _ fact148 («conditional_rule.sum-punctiform» (X := (sp6)) (Y := (Bool)))
private theorem fact193 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact181 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact194 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact180 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact195 : CompactSpace (sp4) :=
  propLogic79 _ _ _ fact151 Shared03.fact240 («conditional_rule.sum-compact» (X := (sp6)) (Y := (Bool)))
private theorem fact196 : LocallyCompactSpace (sp4) :=
  propLogic79 _ _ _ fact153 Shared03.fact280 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (Bool)))
private theorem fact197 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ fact154 Shared01.fact80 («conditional_rule.sum-sigma-compact» (X := (sp6)) (Y := (Bool)))
private theorem fact198 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic83 _ _ _ Shared01.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := (sp6)) (Y := (Bool)))
private theorem fact199 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic105 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp6)) (Y := (Bool)))
private theorem fact200 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h484 : Nonempty (sp6) := condition178
  have _h485 : Nonempty Bool := condition179
  propLogic162 _ _ _ fact133 Shared02.fact536 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp6)) (Y := (Bool)))
private theorem fact201 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact200 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact202 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic9 _ _ _ fact161 Shared03.fact248 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp6)) (Y := (Bool)))
private theorem fact203 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact201 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact204 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic132 _ _ _ Shared01.fact77 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (Bool)))
private theorem fact205 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic154 _ _ _ _ _ fact151 Shared03.fact240 fact164 («conditional_rule.sum-linearly-orderable-compact» (X := (sp6)) (Y := (Bool)))
private theorem fact206 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic81 _ _ _ fact166 («conditional_rule.sum-embeddable-in-real-line» (X := (sp6)) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic81 _ _ _ fact168 («conditional_rule.sum-dim-at-most-one» (X := (sp6)) (Y := (Bool)))
private theorem fact208 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact170 Shared02.fact551 («conditional_rule.sum-finite-dimensional» (X := (sp6)) (Y := (Bool)))
private theorem fact209 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact172 Shared02.fact522 («conditional_rule.sum-countable-dimensional» (X := (sp6)) (Y := (Bool)))
private theorem fact210 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact175 Shared02.fact552 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp6)) (Y := (Bool)))
private theorem fact211 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ fact176 Shared03.fact244 («conditional_rule.sum-completely-metrizable» (X := (sp6)) (Y := (Bool)))
private theorem fact212 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ fact177 Shared03.fact252 («conditional_rule.sum-separable» (X := (sp6)) (Y := (Bool)))
private theorem fact213 : ¬(PreconnectedSpace (sp9)) :=
  have _h512 : Nonempty (Circle × Circle) := condition45
  have _h513 : Nonempty Bool := condition179
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact214 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h516 : Nonempty (Circle × Circle) := condition45
  have _h517 : Nonempty Bool := condition179
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact215 : LocallyConnectedSpace (sp9) :=
  propLogic103 _ _ _ fact108 Shared02.fact536 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact216 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact217 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic59 _ _ _ fact135 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact218 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact217 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact219 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic59 _ _ _ fact128 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact220 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic59 _ _ _ fact139 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact221 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic59 _ _ _ fact141 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact222 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic59 _ _ _ fact143 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact223 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h537 : Nonempty Circle := condition44
  have _h538 : Nonempty Circle := condition44
  propLogic74 _ _ Shared02.fact40 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact224 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic59 _ _ _ fact223 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact225 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h543 : Nonempty Circle := condition44
  propLogic7 _ _ Shared02.fact21 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact226 : ¬(DiscreteTopology (sp9)) :=
  propLogic59 _ _ _ fact225 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact227 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic59 _ _ _ fact147 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact228 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact229 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact213 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact230 : CompactSpace (sp9) :=
  propLogic103 _ _ _ fact124 Shared03.fact240 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact231 : LocallyCompactSpace (sp9) :=
  propLogic103 _ _ _ fact152 Shared03.fact280 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact232 : SigmaCompactSpace (sp9) :=
  propLogic103 _ _ _ fact71 Shared01.fact80 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact233 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic69 _ _ _ Shared01.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact234 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic104 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact235 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h563 : Nonempty (Circle × Circle) := condition45
  have _h564 : Nonempty Bool := condition179
  propLogic164 _ _ _ _ _ fact139 Shared03.fact249 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact236 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact237 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic56 _ _ _ fact160 Shared03.fact248 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact238 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact239 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic63 _ _ _ Shared01.fact77 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact240 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic158 _ _ _ _ _ fact124 Shared03.fact240 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact241 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic59 _ _ _ fact165 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact242 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic59 _ _ _ fact167 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact243 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic103 _ _ _ fact169 Shared02.fact551 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact244 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic103 _ _ _ fact171 Shared02.fact522 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact245 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic103 _ _ _ fact174 Shared02.fact552 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact246 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic103 _ _ _ fact102 Shared03.fact244 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact247 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic103 _ _ _ fact105 Shared03.fact252 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact248 : ¬(PreconnectedSpace (sp8)) :=
  have _h591 : Nonempty Bool := condition179
  have _h592 : Nonempty (Circle × Circle) := condition45
  propLogic81 _ _ _ Shared03.fact283 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact249 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h595 : Nonempty Bool := condition179
  have _h596 : Nonempty (Circle × Circle) := condition45
  propLogic81 _ _ _ Shared01.fact48 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact250 : LocallyConnectedSpace (sp8) :=
  propLogic9 _ _ _ Shared02.fact536 fact108 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact251 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic134 _ _ _ Shared03.fact262 fact110 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact252 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact251 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact253 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h605 : Nonempty Bool := condition179
  have _h606 : Nonempty (Circle × Circle) := condition45
  propLogic83 _ _ _ fact128 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(TotallyDisconnectedSpace (sp8)) :=
  have _h609 : Nonempty Bool := condition179
  have _h610 : Nonempty (Circle × Circle) := condition45
  propLogic83 _ _ _ fact139 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact255 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h613 : Nonempty Bool := condition179
  have _h614 : Nonempty (Circle × Circle) := condition45
  propLogic83 _ _ _ fact141 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact256 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h617 : Nonempty Bool := condition179
  have _h618 : Nonempty (Circle × Circle) := condition45
  propLogic83 _ _ _ fact143 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact257 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h621 : Nonempty Bool := condition179
  have _h622 : Nonempty (Circle × Circle) := condition45
  propLogic83 _ _ _ fact223 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(DiscreteTopology (sp8)) :=
  have _h625 : Nonempty Bool := condition179
  propLogic52 _ _ fact225 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact259 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  have _h628 : Nonempty Bool := condition179
  have _h629 : Nonempty (Circle × Circle) := condition45
  propLogic132 _ _ _ fact147 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  have _h632 : Nonempty Bool := condition179
  have _h633 : Nonempty (Circle × Circle) := condition45
  propLogic132 _ _ _ fact135 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(ContractibleSpace (sp8)) :=
  propLogic81 _ _ _ Shared01.fact49 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic135 _ _ _ Shared01.fact57 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact263 : CompactSpace (sp8) :=
  propLogic9 _ _ _ Shared03.fact240 fact124 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact264 : LocallyCompactSpace (sp8) :=
  propLogic9 _ _ _ Shared03.fact280 fact152 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact265 : SigmaCompactSpace (sp8) :=
  propLogic9 _ _ _ Shared01.fact80 fact71 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact266 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic82 _ _ _ Shared01.fact73 fact74 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact267 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic83 _ _ _ fact156 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact268 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic96 _ _ Shared02.fact30 Shared02.fact30 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact269 : TopologyByExample.HomogeneousSpace (sp8) :=
  propLogic9 _ _ _ Shared03.fact273 fact268 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact270 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact271 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact272 : TopologyByExample.BihomogeneousSpace (sp8) :=
  propLogic9 _ _ _ Shared03.fact272 fact271 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact273 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic277 _ _ _ _ _ Shared03.fact243 fact160 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact274 : TopologyByExample.AdmitsTopologicalGroupStructure (sp8) :=
  propLogic9 _ _ _ Shared03.fact271 fact270 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact275 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h662 : Nonempty Bool := condition179
  have _h663 : Nonempty (Circle × Circle) := condition45
  propLogic135 _ _ _ Shared01.fact77 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact276 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h666 : Nonempty Bool := condition179
  have _h667 : Nonempty (Circle × Circle) := condition45
  propLogic267 _ _ _ _ _ fact124 fact126 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact277 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h670 : Nonempty Bool := condition179
  have _h671 : Nonempty (Circle × Circle) := condition45
  propLogic132 _ _ _ fact165 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact278 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  have _h674 : Nonempty Bool := condition179
  have _h675 : Nonempty (Circle × Circle) := condition45
  propLogic132 _ _ _ fact167 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact279 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic278 _ _ _ _ _ _ _ _ Shared03.fact243 fact169 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact280 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic9 _ _ _ Shared02.fact522 fact171 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact281 : NormalSpace (sp8) :=
  have _h683 : Nonempty Bool := condition179
  propLogic210 _ _ _ Shared03.fact243 fact173 («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact282 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic31 _ _ _ fact281 fact279 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp8)))
private theorem fact283 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic9 _ _ _ Shared03.fact244 fact102 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact284 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic9 _ _ _ Shared03.fact252 fact105 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact285 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic196 _ _ Shared02.fact27 Shared02.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact286 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic5 _ _ fact135 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact287 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic197 _ _ Shared02.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact288 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h697 : Nonempty Circle := condition44
  have _h698 : Nonempty Circle := condition44
  propLogic197 _ _ Shared02.fact39 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact289 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact290 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact291 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact292 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact293 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact294 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact295 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact296 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic87 _ _ _ fact294 fact295 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact297 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic5 _ _ fact296 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact298 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact299 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic5 _ _ fact298 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact300 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact301 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic37 _ _ _ fact289 fact300 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact302 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic32 _ _ _ fact293 fact301 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact303 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact304 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact305 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact306 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact307 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact308 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact309 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact310 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact311 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact312 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact313 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic302 _ _ _ _ _ fact294 fact312 fact311 fact308 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact314 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact315 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic5 _ _ fact304 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact316 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic33 _ _ _ _ fact289 fact314 fact315 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact317 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact318 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact319 : TopologyByExample.EuclideanEmbeddable TopologyByExample.TopologistsSineCurve := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact320 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact319 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact321 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic35 _ _ _ fact289 fact317 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact322 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic117 _ _ _ fact320 fact321 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact323 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact324 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h749 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h748 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic32 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact289 fact291 h749
  exact h748
private theorem fact326 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact327 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact328 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic85 _ _ _ _ _ fact311 fact327 fact314 fact306 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact329 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact328 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact330 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic80 _ _ _ _ fact329 fact320 fact327 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact331 : ParacompactSpace TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact332 : NormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic9 _ _ _ fact331 fact294 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact333 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic31 _ _ _ fact332 fact329 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact334 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact320 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition335 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h767 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h767
private theorem fact336 : ¬(PreconnectedSpace (sp2)) :=
  have _h768 : Nonempty TopologyByExample.OpenRigidDendrite := condition335
  have _h769 : Nonempty TopologyByExample.OpenRigidDendrite := condition335
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact337 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h772 : Nonempty TopologyByExample.OpenRigidDendrite := condition335
  have _h773 : Nonempty TopologyByExample.OpenRigidDendrite := condition335
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact338 : LocallyConnectedSpace (sp2) :=
  propLogic75 _ _ Shared01.fact258 Shared01.fact258 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact339 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact336 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact340 : T1Space (sp2) :=
  propLogic75 _ _ Shared01.fact245 Shared01.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact341 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact262 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact342 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic0 _ _ _ fact340 fact341 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact343 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact266 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact344 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact267 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact269 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact346 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact264 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact347 : ¬(DiscreteTopology (sp2)) :=
  propLogic74 _ _ Shared01.fact252 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact348 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact263 («conditional_rule.sum-punctiform» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact349 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic75 _ _ Shared01.fact246 Shared01.fact246 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact350 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact351 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact352 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (sp2)))
private theorem fact353 : ¬(CompactSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact232 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact354 : LocallyCompactSpace (sp2) :=
  propLogic75 _ _ Shared01.fact239 Shared01.fact239 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact355 : SigmaCompactSpace (sp2) :=
  propLogic75 _ _ Shared01.fact241 Shared01.fact241 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact356 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact261 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact357 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic76 _ _ Shared01.fact257 Shared01.fact257 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact358 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic87 _ _ _ Shared01.fact230 Shared01.fact256 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact359 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic74 _ _ fact358 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact360 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact361 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact360 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact362 : SecondCountableTopology (sp2) :=
  propLogic75 _ _ Shared01.fact237 Shared01.fact237 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact363 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic117 _ _ _ fact362 fact359 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact364 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact365 : ¬(TopologyByExample.RigidSpace (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact366 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic74 _ _ Shared01.fact250 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h830 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h827 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact362 fact366 h830
  exact h827
private theorem fact368 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic75 _ _ Shared01.fact247 Shared01.fact247 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact369 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic75 _ _ Shared01.fact248 Shared01.fact248 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact370 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic75 _ _ Shared01.fact249 Shared01.fact249 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact371 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic75 _ _ Shared01.fact268 Shared01.fact268 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact372 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic75 _ _ Shared01.fact233 Shared01.fact233 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact373 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic75 _ _ Shared01.fact265 Shared01.fact265 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact374 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact375 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact376 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact377 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact378 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact379 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty TopologyByExample.WarsawCircle := by
  have h849 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h849
private theorem fact381 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h850 : Nonempty TopologyByExample.WarsawCircle := condition380
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact382 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic32 _ _ _ fact376 fact381 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact383 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic5 _ _ fact378 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact384 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact385 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h857 : Nonempty TopologyByExample.WarsawCircle := condition380
  propLogic37 _ _ _ fact384 fact379 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact386 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic250 _ _ _ _ fact377 fact383 fact385 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
private theorem fact387 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic35 _ _ _ fact377 fact381 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact388 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact378 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact389 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic37 _ _ _ fact375 fact388 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact390 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic5 _ _ fact389 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact391 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact383 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact392 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic37 _ _ _ fact375 fact391 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact393 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic20 _ _ _ fact376 fact381 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact394 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact395 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact396 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact397 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact398 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact399 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact384 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact400 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic9 _ _ _ fact398 fact399 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact401 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact384 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact402 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  have _h887 : Nonempty TopologyByExample.WarsawCircle := condition380
  propLogic25 _ _ fact399 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact403 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact404 : T1Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact405 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic33 _ _ _ _ fact375 fact404 fact381 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact406 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact407 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact406 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact408 : TopologyByExample.EuclideanEmbeddable TopologyByExample.WarsawCircle := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact409 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact410 : BaireSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact396 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.WarsawCircle)))
private theorem fact411 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic91 _ _ _ _ _ fact375 fact409 fact410 fact406 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact412 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact413 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h906 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * -
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h905 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic32 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact375 fact378 h906
  exact h905
private theorem fact415 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact416 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic85 _ _ _ _ _ fact401 fact398 fact404 fact395 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact417 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact416 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact418 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic80 _ _ _ _ fact417 fact409 fact398 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact419 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ _ fact384 fact403 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact420 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic31 _ _ _ fact419 fact417 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact421 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact409 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact422 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact423 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact422 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact424 : TopologyByExample.CWComplexSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.CWComplexes.closedRealRaySums_cw
private theorem fact425 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ fact424 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact426 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact422 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact427 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact426 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact428 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact429 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact430 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact429 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact431 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact432 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ fact431 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact433 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact434 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ fact433 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact435 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic9 _ _ _ fact432 fact434 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact436 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact437 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact438 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ fact437 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact439 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ fact431 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact440 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact439 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact441 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact442 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact443 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic303 _ _ _ _ _ _ _ fact435 fact436 fact438 fact440 fact441 fact442 (fun _ h2 _ _ _ h6 ↦ «conditional_rule.lc-noncompact-zero-dim-2nd-t1-no-iso-implies-cdh» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h2 := h2) (h6 := h6))
private theorem fact444 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact445 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact442 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact446 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic78 _ _ _ fact444 fact445 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact447 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact448 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ fact437 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact449 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact423 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact450 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact422 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact451 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact433 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition452 : Nonempty TopologyByExample.ClosedRealRaySums.Space := by
  have h960 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  exact h960
private theorem fact453 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  have _h961 : Nonempty TopologyByExample.ClosedRealRaySums.Space := condition452
  propLogic25 _ _ fact434 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact454 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact455 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact454 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact456 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact455 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact457 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact458 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact459 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact437 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact460 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ fact459 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact461 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact437 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h975 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h974 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic2 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact458 h975
    exact h974
private theorem fact463 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic19 _ _ _ _ fact438 fact462 fact461 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact464 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic9 _ _ _ fact431 fact434 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact465 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic73 _ _ fact442 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition466 : Nonempty (sp7) := by
  have h985 : Nonempty unitInterval := condition1
  let : Nonempty unitInterval := h985
  have h984 : Nonempty (sp7) := inferInstance
  exact h984
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition467 : Nonempty ((sp7) ⊕ unitInterval) := by
  have h986 : Nonempty (sp7) := condition466
  let : Nonempty (sp7) := h986
  have h983 : Nonempty ((sp7) ⊕ unitInterval) := inferInstance
  exact h983
private theorem fact468 : ¬(PreconnectedSpace (sp3)) :=
  have _h982 : Nonempty (ℕ → Bool) := condition130
  have _h987 : Nonempty ((sp7) ⊕ unitInterval) := condition467
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact469 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h990 : Nonempty (ℕ → Bool) := condition130
  have _h991 : Nonempty ((sp7) ⊕ unitInterval) := condition467
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact470 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic182 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact471 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact468 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact472 : T1Space (sp7) :=
  propLogic75 _ _ Shared03.fact458 Shared03.fact458 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact473 : T1Space ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact472 Shared03.fact458 («conditional_rule.sum-t1» (X := (sp7)) (Y := (unitInterval)))
private theorem fact474 : T1Space (sp3) :=
  propLogic181 _ _ _ Shared03.fact270 fact473 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact475 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic74 _ _ Shared03.fact479 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact476 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((sp7) ⊕ unitInterval)) :=
  propLogic59 _ _ _ fact475 («conditional_rule.sum-totally-path-disconnected» (X := (sp7)) (Y := (unitInterval)))
private theorem fact477 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic183 _ _ _ fact476 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact478 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact474 fact477 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact479 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic74 _ _ Shared03.fact478 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact480 : ¬(TotallyDisconnectedSpace ((sp7) ⊕ unitInterval)) :=
  propLogic59 _ _ _ fact479 («conditional_rule.sum-totally-disconnected» (X := (sp7)) (Y := (unitInterval)))
private theorem fact481 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic183 _ _ _ fact480 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact482 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic74 _ _ Shared03.fact480 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact483 : ¬(TotallySeparatedSpace ((sp7) ⊕ unitInterval)) :=
  propLogic59 _ _ _ fact482 («conditional_rule.sum-totally-separated» (X := (sp7)) (Y := (unitInterval)))
private theorem fact484 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic183 _ _ _ fact483 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact485 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic74 _ _ Shared03.fact482 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact486 : ¬(ZeroDimensionalSpace ((sp7) ⊕ unitInterval)) :=
  propLogic59 _ _ _ fact485 («conditional_rule.sum-zero-dimensional» (X := (sp7)) (Y := (unitInterval)))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic183 _ _ _ fact486 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact488 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic182 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact489 : ¬(DiscreteTopology (sp3)) :=
  propLogic182 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact490 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic74 _ _ Shared03.fact471 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact491 : ¬(TopologyByExample.PunctiformSpace ((sp7) ⊕ unitInterval)) :=
  propLogic59 _ _ _ fact490 («conditional_rule.sum-punctiform» (X := (sp7)) (Y := (unitInterval)))
private theorem fact492 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic183 _ _ _ fact491 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact493 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic75 _ _ Shared03.fact456 Shared03.fact456 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact494 : TopologyByExample.HasCountableDispersionSet ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact493 Shared03.fact456 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp7)) (Y := (unitInterval)))
private theorem fact495 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic181 _ _ _ Shared03.fact384 fact494 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact496 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact469 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact497 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact468 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact498 : CompactSpace (sp7) :=
  propLogic75 _ _ Shared03.fact438 Shared03.fact438 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact499 : CompactSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact498 Shared03.fact438 («conditional_rule.sum-compact» (X := (sp7)) (Y := (unitInterval)))
private theorem fact500 : CompactSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact241 fact499 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact501 : LocallyCompactSpace (sp7) :=
  propLogic75 _ _ Shared03.fact463 Shared03.fact463 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact502 : LocallyCompactSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact501 Shared03.fact463 («conditional_rule.sum-locally-compact» (X := (sp7)) (Y := (unitInterval)))
private theorem fact503 : LocallyCompactSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact281 fact502 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact504 : SigmaCompactSpace (sp7) :=
  propLogic75 _ _ Shared03.fact476 Shared03.fact476 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact505 : SigmaCompactSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact504 Shared03.fact476 («conditional_rule.sum-sigma-compact» (X := (sp7)) (Y := (unitInterval)))
private theorem fact506 : SigmaCompactSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact296 fact505 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact507 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic182 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact508 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic76 _ _ Shared03.fact460 Shared03.fact460 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact509 : ¬(TopologyByExample.HasIsolatedPoint ((sp7) ⊕ unitInterval)) :=
  propLogic72 _ _ _ fact508 Shared03.fact460 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp7)) (Y := (unitInterval)))
private theorem fact510 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic215 _ _ _ Shared03.fact275 fact509 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact511 : LocallyConnectedSpace (sp7) :=
  propLogic75 _ _ Shared03.fact464 Shared03.fact464 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact512 : LocallyConnectedSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact511 Shared03.fact464 («conditional_rule.sum-locally-connected» (X := (sp7)) (Y := (unitInterval)))
private theorem fact513 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h1080 : Nonempty (ℕ → Bool) := condition130
  have _h1081 : Nonempty ((sp7) ⊕ unitInterval) := condition467
  propLogic151 _ _ _ Shared03.fact284 fact512 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact514 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact513 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact515 : SecondCountableTopology (sp7) :=
  propLogic75 _ _ Shared03.fact474 Shared03.fact474 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact516 : SecondCountableTopology ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact515 Shared03.fact474 («conditional_rule.sum-second-countable» (X := (sp7)) (Y := (unitInterval)))
private theorem fact517 : SecondCountableTopology (sp3) :=
  propLogic181 _ _ _ Shared03.fact289 fact516 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact518 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic74 _ _ Shared03.fact469 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact519 : ¬(TopologyByExample.OpenOrbitsSpace ((sp7) ⊕ unitInterval)) :=
  propLogic59 _ _ _ fact518 («conditional_rule.sum-open-orbits» (X := (sp7)) (Y := (unitInterval)))
private theorem fact520 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic183 _ _ _ fact519 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact521 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic117 _ _ _ fact517 fact520 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact522 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact514 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact523 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic211 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1106 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h1105 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic304 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) Shared03.fact438 Shared03.fact438 Shared03.fact442 Shared03.fact442 h1106
    exact h1105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : ∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1107 : (((CompactSpace (sp7)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (sp7)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (sp7)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := sp7
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (sp7)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (sp7)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (sp7)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h1104 : ∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder := propLogic226 (CompactSpace unitInterval) (CompactSpace (sp7)) (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) fact498 Shared03.fact438 fact524 Shared03.fact442 h1107
    exact h1104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1108 : (((CompactSpace (ℕ → Bool)) → (CompactSpace ((sp7) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((sp7) ⊕ unitInterval)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((sp7) ⊕ unitInterval)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := (sp7) ⊕ unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace ((sp7) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((sp7) ⊕ unitInterval)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((sp7) ⊕ unitInterval)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder)))
    have h1103 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := propLogic195 (CompactSpace ((sp7) ⊕ unitInterval)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((sp7) ⊕ unitInterval), @OrderTopology ((sp7) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact241 fact499 Shared03.fact415 fact525 h1108
    exact h1103
private theorem fact527 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic75 _ _ Shared03.fact448 Shared03.fact448 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact528 : TopologyByExample.EmbeddableInRealLine ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact527 Shared03.fact448 («conditional_rule.sum-embeddable-in-real-line» (X := (sp7)) (Y := (unitInterval)))
private theorem fact529 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic181 _ _ _ Shared03.fact256 fact528 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact530 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic75 _ _ Shared03.fact453 Shared03.fact453 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact531 : TopologyByExample.DimAtMostOneSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact530 Shared03.fact453 («conditional_rule.sum-dim-at-most-one» (X := (sp7)) (Y := (unitInterval)))
private theorem fact532 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact374 fact531 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact533 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic75 _ _ Shared03.fact455 Shared03.fact455 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact534 : TopologyByExample.FiniteDimensionalSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact533 Shared03.fact455 («conditional_rule.sum-finite-dimensional» (X := (sp7)) (Y := (unitInterval)))
private theorem fact535 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact380 fact534 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact536 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic75 _ _ Shared03.fact449 Shared03.fact449 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact537 : TopologyByExample.CountableDimensionalSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact536 Shared03.fact449 («conditional_rule.sum-countable-dimensional» (X := (sp7)) (Y := (unitInterval)))
private theorem fact538 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact257 fact537 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact539 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic75 _ _ Shared03.fact481 Shared03.fact481 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact540 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact539 Shared03.fact481 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp7)) (Y := (unitInterval)))
private theorem fact541 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact417 fact540 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact542 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic75 _ _ Shared03.fact441 Shared03.fact441 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact543 : TopologicalSpace.IsCompletelyMetrizableSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact542 Shared03.fact441 («conditional_rule.sum-completely-metrizable» (X := (sp7)) (Y := (unitInterval)))
private theorem fact544 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact245 fact543 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact545 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic75 _ _ Shared03.fact475 Shared03.fact475 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact546 : TopologicalSpace.SeparableSpace ((sp7) ⊕ unitInterval) :=
  propLogic103 _ _ _ fact545 Shared03.fact475 («conditional_rule.sum-separable» (X := (sp7)) (Y := (unitInterval)))
private theorem fact547 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact253 fact546 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((sp7) ⊕ unitInterval)))
private theorem fact548 : ¬(PreconnectedSpace (sp7)) :=
  have _h1152 : Nonempty unitInterval := condition1
  have _h1153 : Nonempty unitInterval := condition1
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact549 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h1156 : Nonempty unitInterval := condition1
  have _h1157 : Nonempty unitInterval := condition1
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact550 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact548 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact551 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic0 _ _ _ fact472 fact475 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact552 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic74 _ _ Shared03.fact473 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact553 : ¬(DiscreteTopology (sp7)) :=
  propLogic74 _ _ Shared03.fact454 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact554 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact549 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact555 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact548 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact556 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic74 _ _ Shared03.fact468 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact557 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact518 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp7)))
private theorem fact558 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact557 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact559 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := TopologyByExample.PolishSpaces.twoClosedIntervals_not_cdh
private theorem fact560 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact558 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact561 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic197 _ _ Shared03.fact472 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact562 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic124 _ _ _ Shared03.fact462 Shared03.fact454 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact563 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic5 _ _ fact562 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact564 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic6 _ _ Shared03.fact461 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact565 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition566 : Nonempty ℝ := by
  have h1190 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1190
private theorem fact567 : ¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h1191 : Nonempty ℝ := condition566
  have _h1192 : Nonempty unitInterval := condition1
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact568 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  have _h1195 : Nonempty ℝ := condition566
  have _h1196 : Nonempty unitInterval := condition1
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact569 : LocallyConnectedSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact427 Shared03.fact464 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact570 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact567 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact571 : T1Space ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact439 Shared03.fact458 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact572 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact573 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogic0 _ _ _ fact571 fact572 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact574 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact575 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact576 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact577 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact578 : ¬(DiscreteTopology ((ℝ) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared02.fact419 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact579 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact580 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact421 Shared03.fact456 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact581 : ¬(ContractibleSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact568 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact582 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval))) :=
  propLogic5 _ _ fact567 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact583 : ¬(CompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared02.fact404 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact584 : LocallyCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact425 Shared03.fact463 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact585 : SigmaCompactSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact436 Shared03.fact476 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact586 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared02.fact428 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact587 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval))) :=
  propLogic72 _ _ _ Shared02.fact423 Shared03.fact460 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact588 : ¬(TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic69 _ _ _ Shared03.fact469 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact589 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact588 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact590 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact589 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact591 : SecondCountableTopology ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact433 Shared03.fact474 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact592 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic117 _ _ _ fact591 fact588 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact593 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact590 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (unitInterval))))
private theorem fact594 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval))) :=
  propLogic64 _ _ _ Shared02.fact431 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact595 : ¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder) :=
  have _h1251 : Nonempty unitInterval := condition1
  propLogic188 _ _ _ _ _ Shared02.fact410 Shared02.fact422 Shared03.fact438 Shared02.fact404 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact596 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact412 Shared03.fact448 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact597 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact415 Shared03.fact453 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact598 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact420 Shared03.fact455 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact599 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact413 Shared03.fact449 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact600 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact443 Shared03.fact481 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact601 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact405 Shared03.fact441 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (unitInterval)))
private theorem fact602 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared02.fact434 Shared03.fact475 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition603 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := by
  have h1270 : Nonempty (ℕ → Bool) := condition130
  let : Nonempty (ℕ → Bool) := h1270
  have h1269 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := inferInstance
  exact h1269
private theorem fact604 : ¬(PreconnectedSpace (sp5)) :=
  have _h1268 : Nonempty ℝ := condition566
  have _h1271 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition603
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact605 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h1274 : Nonempty ℝ := condition566
  have _h1275 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition603
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact606 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact607 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic183 _ _ _ fact606 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact608 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact604 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact609 : T1Space ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact270 Shared03.fact458 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact610 : T1Space (sp5) :=
  propLogic181 _ _ _ Shared02.fact439 fact609 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact611 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic182 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact612 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic0 _ _ _ fact610 fact611 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact613 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic182 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact614 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic182 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact615 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic182 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact616 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic182 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact617 : ¬(DiscreteTopology (sp5)) :=
  propLogic182 _ _ _ Shared02.fact419 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact618 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic182 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact619 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact384 Shared03.fact456 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact620 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic181 _ _ _ Shared02.fact421 fact619 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact621 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact605 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact622 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact604 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact623 : ¬(CompactSpace (sp5)) :=
  propLogic182 _ _ _ Shared02.fact404 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact624 : LocallyCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact281 Shared03.fact463 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact625 : LocallyCompactSpace (sp5) :=
  propLogic181 _ _ _ Shared02.fact425 fact624 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact626 : SigmaCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact296 Shared03.fact476 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact627 : SigmaCompactSpace (sp5) :=
  propLogic181 _ _ _ Shared02.fact436 fact626 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact628 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic182 _ _ _ Shared02.fact428 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact629 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic72 _ _ _ Shared03.fact275 Shared03.fact460 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact630 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic215 _ _ _ Shared02.fact423 fact629 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact631 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h1328 : Nonempty ℝ := condition566
  have _h1329 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition603
  propLogic202 _ _ _ Shared02.fact427 fact606 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact632 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact631 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact633 : SecondCountableTopology ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact289 Shared03.fact474 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact634 : SecondCountableTopology (sp5) :=
  propLogic181 _ _ _ Shared02.fact433 fact633 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact635 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic69 _ _ _ Shared03.fact469 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact636 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic183 _ _ _ fact635 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact637 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic117 _ _ _ fact634 fact636 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp5)))
private theorem fact638 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact632 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact639 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic211 _ _ _ Shared02.fact431 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact640 : CompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact241 Shared03.fact438 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact641 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h1350 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := condition603
  propLogic188 _ _ _ _ _ Shared02.fact410 Shared02.fact422 fact640 Shared02.fact404 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact642 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact256 Shared03.fact448 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact643 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic181 _ _ _ Shared02.fact412 fact642 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact644 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact374 Shared03.fact453 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact645 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic181 _ _ _ Shared02.fact415 fact644 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact646 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact380 Shared03.fact455 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact647 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic181 _ _ _ Shared02.fact420 fact646 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact648 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact257 Shared03.fact449 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact649 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic181 _ _ _ Shared02.fact413 fact648 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact650 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact417 Shared03.fact481 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact651 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic181 _ _ _ Shared02.fact443 fact650 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact652 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact245 Shared03.fact441 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact653 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic181 _ _ _ Shared02.fact405 fact652 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact654 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogic103 _ _ _ Shared03.fact253 Shared03.fact475 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact655 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic181 _ _ _ Shared02.fact434 fact654 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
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
theorem witness13 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact36, fact39, fact109, fact111, fact112, fact92, fact113, fact114, fact115, fact116, fact49, fact117, fact60, fact63, fact65, fact67, fact69, fact72, fact75, fact118, fact119, fact120, fact121, fact122, fact123, fact127, fact129, fact94, fact96, fact98, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact36) (dec_true fact39) (dec_true fact109) (dec_false fact111) (dec_false fact112) (dec_false fact92) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact49) (dec_false fact117) (dec_false fact60) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_true fact72) (dec_false fact75) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact127) (dec_false fact129) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact103, fact106⟩, realises13⟩
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨fact131, fact132, fact133, fact134, fact137, fact138, fact140, fact142, fact144, fact145, fact146, fact148, fact136, fact149, fact150, fact151, fact153, fact154, fact155, fact157, fact158, fact159, fact161, fact162, fact163, fact164, fact166, fact168, fact170, fact172, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact137) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_false fact136) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_true fact153) (dec_true fact154) (dec_false fact155) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_true fact170) (dec_true fact172) (dec_true fact175)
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
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact35, fact38, fact108, fact285, fact286, fact128, fact139, fact141, fact143, fact223, fact225, fact147, fact135, fact62, fact287, fact124, fact152, fact71, fact74, fact156, fact268, fact271, fact160, fact270, fact288, fact126, fact165, fact167, fact169, fact171, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact35) (dec_true fact38) (dec_true fact108) (dec_false fact285) (dec_false fact286) (dec_false fact128) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact223) (dec_false fact225) (dec_false fact147) (dec_false fact135) (dec_false fact62) (dec_false fact287) (dec_true fact124) (dec_true fact152) (dec_true fact71) (dec_false fact74) (dec_false fact156) (dec_true fact268) (dec_true fact271) (dec_true fact160) (dec_true fact270) (dec_false fact288) (dec_false fact126) (dec_false fact165) (dec_false fact167) (dec_true fact169) (dec_true fact171) (dec_true fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact102, fact105⟩, realises99⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact289, fact290, fact291, fact296, fact297, fact295, fact298, fact299, fact301, fact302, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact313, fact316, fact317, fact318, fact322, fact323, fact324, fact325, fact326, fact328, fact329, fact330, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact296) (dec_false fact297) (dec_false fact295) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_false fact302) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_false fact313) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact328) (dec_true fact329) (dec_true fact330) (dec_true fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact292, fact334⟩, realises110⟩
-- 0010000000001000110000000001111: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyConnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(ContractibleSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (SigmaCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), @OrderTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := ⟨fact336, fact337, fact338, fact339, fact342, fact341, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact352, fact353, fact354, fact355, fact356, fact357, fact360, fact361, fact363, fact364, fact365, fact367, fact366, fact368, fact369, fact370, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact342) (dec_false fact341) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact360) (dec_false fact361) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact367) (dec_false fact366) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, ⟨fact372, fact373⟩, realises114⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact375, fact377, fact378, fact382, fact386, fact387, fact389, fact390, fact392, fact393, fact388, fact394, fact395, fact379, fact374, fact384, fact400, fact401, fact402, fact405, fact406, fact407, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact375) (dec_true fact377) (dec_false fact378) (dec_false fact382) (dec_false fact386) (dec_false fact387) (dec_false fact389) (dec_false fact390) (dec_false fact392) (dec_false fact393) (dec_false fact388) (dec_false fact394) (dec_true fact395) (dec_false fact379) (dec_true fact374) (dec_true fact384) (dec_true fact400) (dec_true fact401) (dec_false fact402) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_true fact417) (dec_true fact418) (dec_true fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact396, fact421⟩, realises123⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact422, fact423, fact425, fact426, fact427, fact428, fact429, fact430, fact443, fact446, fact445, fact447, fact448, fact449, fact450, fact436, fact435, fact451, fact453, fact441, fact454, fact455, fact442, fact456, fact457, fact458, fact437, fact459, fact460, fact461, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact422) (dec_false fact423) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact443) (dec_false fact446) (dec_false fact445) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact436) (dec_true fact435) (dec_true fact451) (dec_false fact453) (dec_false fact441) (dec_false fact454) (dec_false fact455) (dec_false fact442) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_true fact437) (dec_true fact459) (dec_true fact460) (dec_true fact461) (dec_true fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact464, fact465⟩, realises161⟩
-- 0000000000001001110000000111111: sum(cantor-set, three-closed-intervals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) := ⟨fact468, fact469, fact470, fact471, fact478, fact477, fact481, fact484, fact487, fact488, fact489, fact492, fact495, fact496, fact497, fact500, fact503, fact506, fact507, fact510, fact513, fact514, fact521, fact522, fact523, fact526, fact529, fact532, fact535, fact538, fact541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  Core.mk_realises 2114162688 (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact478) (dec_false fact477) (dec_false fact481) (dec_false fact484) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact492) (dec_true fact495) (dec_false fact496) (dec_false fact497) (dec_true fact500) (dec_true fact503) (dec_true fact506) (dec_false fact507) (dec_false fact510) (dec_false fact513) (dec_false fact514) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact526) (dec_true fact529) (dec_true fact532) (dec_true fact535) (dec_true fact538) (dec_true fact541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), inferInstance, ⟨fact544, fact547⟩, realises163⟩
-- 0010000000001001110000000111111: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (LocallyConnectedSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(DiscreteTopology (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval)) ∧ (¬(ContractibleSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (unitInterval ⊕ unitInterval))) ∧ (CompactSpace (unitInterval ⊕ unitInterval)) ∧ (LocallyCompactSpace (unitInterval ⊕ unitInterval)) ∧ (SigmaCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval)) := ⟨fact548, fact549, fact511, fact550, fact551, fact475, fact479, fact482, fact485, fact552, fact553, fact490, fact493, fact554, fact555, fact498, fact501, fact504, fact556, fact508, fact557, fact558, fact559, fact560, fact561, fact524, fact527, fact530, fact533, fact536, fact539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false fact548) (dec_false fact549) (dec_true fact511) (dec_false fact550) (dec_false fact551) (dec_false fact475) (dec_false fact479) (dec_false fact482) (dec_false fact485) (dec_false fact552) (dec_false fact553) (dec_false fact490) (dec_true fact493) (dec_false fact554) (dec_false fact555) (dec_true fact498) (dec_true fact501) (dec_true fact504) (dec_false fact556) (dec_false fact508) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact524) (dec_true fact527) (dec_true fact530) (dec_true fact533) (dec_true fact536) (dec_true fact539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨fact542, fact545⟩, realises164⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared03.fact445, Shared03.fact470, Shared03.fact464, fact562, fact563, Shared03.fact479, Shared03.fact478, Shared03.fact480, Shared03.fact482, Shared03.fact473, Shared03.fact454, Shared03.fact471, Shared03.fact456, Shared03.fact446, Shared03.fact444, Shared03.fact438, Shared03.fact463, Shared03.fact476, Shared03.fact468, Shared03.fact460, Shared03.fact461, fact564, Shared03.fact447, fact565, Shared03.fact472, Shared03.fact442, Shared03.fact448, Shared03.fact453, Shared03.fact455, Shared03.fact449, Shared03.fact481⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared03.fact445) (dec_true Shared03.fact470) (dec_true Shared03.fact464) (dec_false fact562) (dec_false fact563) (dec_false Shared03.fact479) (dec_false Shared03.fact478) (dec_false Shared03.fact480) (dec_false Shared03.fact482) (dec_false Shared03.fact473) (dec_false Shared03.fact454) (dec_false Shared03.fact471) (dec_true Shared03.fact456) (dec_true Shared03.fact446) (dec_true Shared03.fact444) (dec_true Shared03.fact438) (dec_true Shared03.fact463) (dec_true Shared03.fact476) (dec_false Shared03.fact468) (dec_false Shared03.fact460) (dec_false Shared03.fact461) (dec_false fact564) (dec_false Shared03.fact447) (dec_false fact565) (dec_false Shared03.fact472) (dec_true Shared03.fact442) (dec_true Shared03.fact448) (dec_true Shared03.fact453) (dec_true Shared03.fact455) (dec_true Shared03.fact449) (dec_true Shared03.fact481)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared03.fact441, Shared03.fact475⟩, realises165⟩
-- 0010000000001000110000000011111: sum(real-line, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(PreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (unitInterval))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (unitInterval)), @OrderTopology ((ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (unitInterval))) := ⟨fact567, fact568, fact569, fact570, fact573, fact572, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact589, fact590, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((ℝ) ⊕ (unitInterval)) = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  Core.mk_realises 2080575492 (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact570) (dec_false fact573) (dec_false fact572) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_true fact585) (dec_false fact586) (dec_false fact587) (dec_false fact589) (dec_false fact590) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_true fact597) (dec_true fact598) (dec_true fact599) (dec_true fact600)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575492 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact601, fact602⟩, realises211⟩
-- 0000000000001000110000000011111: sum(real-line, sum(cantor-set, unit-interval))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) := ⟨fact604, fact605, fact607, fact608, fact612, fact611, fact613, fact614, fact615, fact616, fact617, fact618, fact620, fact621, fact622, fact623, fact625, fact627, fact628, fact630, fact631, fact632, fact637, fact638, fact639, fact641, fact643, fact645, fact647, fact649, fact651⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  Core.mk_realises 2080575488 (dec_false fact604) (dec_false fact605) (dec_false fact607) (dec_false fact608) (dec_false fact612) (dec_false fact611) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_true fact625) (dec_true fact627) (dec_false fact628) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact641) (dec_true fact643) (dec_true fact645) (dec_true fact647) (dec_true fact649) (dec_true fact651)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), inferInstance, ⟨fact653, fact655⟩, realises216⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
